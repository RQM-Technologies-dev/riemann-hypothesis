import Lean

/- Standalone measurement executable. Counts declarations reachable from the chosen
root in the two compiled project trees. Counts type and body nodes of differences
only. No theorem or proof module imports this executable. -/

open Lean

/-- The frontiers contain heap-owned strings because each module mapping is released after use. -/
structure AuditState where
  old : Std.HashSet String
  trial : Std.HashSet String
  oldCount : Nat := 0
  trialCount : Nat := 0
  oldNodes : Nat := 0
  trialNodes : Nat := 0
  deriving Inhabited

private def size (ci : ConstantInfo) : IO Nat := do
  let a ← (ShareCommon.shareCommon' ci.type).numObjs
  if let some v := ci.value? true then return a + (← (ShareCommon.shareCommon' v).numObjs)
  return a

private def moduleStep (data : ModuleData) (mode : String) (state : AuditState) : IO AuditState := do
  let mut s := state
  let mut here : Std.HashMap Name Nat := {}
  let mut todo : Array (Nat × Bool × Bool) := #[]
  for i in [:data.constNames.size] do
    let n := data.constNames[i]!
    let k := n.toString
    here := here.insert n i
    let a := mode != "+" && s.old.contains k
    let b := mode != "-" && s.trial.contains k
    if a || b then todo := todo.push (i,a,b)
  let mut seenA : Std.HashSet Nat := {}
  let mut seenB : Std.HashSet Nat := {}
  while let some (i,a,b) := todo.back? do
    todo := todo.pop
    let a := a && !seenA.contains i
    let b := b && !seenB.contains i
    if !a && !b then continue
    if a then seenA := seenA.insert i
    if b then seenB := seenB.insert i
    let ci := data.constants[i]!
    for n in ci.getUsedConstantsAsSet.toList do
      if let some j := here[n]? then
        todo := todo.push (j,a,b)
      else
        let k := n.toString
        if (a && !s.old.contains k) || (b && !s.trial.contains k) then
          let owned := String.ofList k.toList
          if a then s := {s with old := s.old.insert owned}
          if b then s := {s with trial := s.trial.insert owned}
  for i in seenA do
    s := {s with old := s.old.erase data.constNames[i]!.toString}
    if !seenB.contains i then s := {s with oldNodes := s.oldNodes + (← size data.constants[i]!)}
  for i in seenB do
    s := {s with trial := s.trial.erase data.constNames[i]!.toString}
    if !seenA.contains i then s := {s with trialNodes := s.trialNodes + (← size data.constants[i]!)}
  return {s with oldCount := s.oldCount + seenA.size, trialCount := s.trialCount + seenB.size}

-- Only owned strings and naturals survive moduleStep. Unmap each module before the next read.
private unsafe def scan (path mode : String) (s : AuditState) : IO AuditState := do
  let (data, region) ← readModuleData path
  let next ← moduleStep data mode s
  region.free
  return next

/-- A project declaration left in a frontier means the supplied module order missed a dependency. -/
private unsafe def verifyFrontier (path : String) (frontier : Std.HashSet String) : IO Unit := do
  let (data, region) ← readModuleData path
  for n in data.constNames do
    if frontier.contains n.toString then
      throw <| IO.userError s!"unresolved project declaration {n} in {path}"
  region.free

unsafe def main (args : List String) : IO Unit := do
  let [manifest, root, rest] := args | throw <| IO.userError "expected manifest root frontier-output"
  let lines := (← IO.FS.readFile manifest).trimAscii.toString.splitOn "\n"
  let mut state : AuditState := {old := {root}, trial := {root}}
  let mut count := 0
  for line in lines do
    let [mode,path] := line.splitOn "\t" | throw <| IO.userError line
    state ← scan path mode state
    count := count + 1
    if count % 10000 == 0 then
      let stdout ← IO.getStdout
      stdout.putStrLn s!"{count} modules"
      stdout.flush
  if state.oldCount == 0 || state.trialCount == 0 then
    throw <| IO.userError s!"root {root} was missing from a project closure"
  let frontier := state.old.union state.trial
  for line in lines do
    let [_, path] := line.splitOn "\t" | throw <| IO.userError line
    verifyFrontier path frontier
  IO.FS.writeFile rest (String.intercalate "\n" frontier.toList)
  IO.println s!"old declarations {state.oldCount}; trial declarations {state.trialCount}"
  IO.println s!"exclusive/changed expression nodes: old {state.oldNodes}; trial {state.trialNodes}"
  IO.println s!"trial minus original nodes: {(state.trialNodes : Int) - (state.oldNodes : Int)}"
