import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/- Standalone abstract lemmas. See docs/theta-pairing-audit.md for the specialization. -/
open scoped ComplexConjugate
namespace ThetaPairing

/-- At any p-adic embedding the unit ball in C is not stable under ordinary conjugation. -/
theorem escapingScalar (v : ℂ →*₀ ℝ) (pos : ∀ z : ℂ, z ≠ 0 → 0 < v z)
    (ultra : ∀ z w, v (z + w) ≤ max (v z) (v w))
    (p : ℕ) (hp : 2 ≤ p) (small : v (p : ℂ) < 1) :
    ∃ a : ℂ, v a ≤ 1 ∧ 1 < v (conj a) := by
  let t := Real.sqrt (4 * (p : ℝ) - 1)
  let z := (1 + Complex.I * (t : ℂ)) / 2
  have ht : (t : ℂ)^2 = 4 * (p : ℂ) - 1 := by
    have h : (2 : ℝ) ≤ p := by exact_mod_cast hp
    rw [← Complex.ofReal_pow, show t ^ 2 = _ from Real.sq_sqrt (show 0 ≤ 4 * (p : ℝ) - 1 by linarith)]
    push_cast
    rfl
  have hsum : z + conj z = 1 := by simp only [z, map_div₀, map_ofNat, map_one, map_add, map_mul, Complex.conj_I, Complex.conj_ofReal]; ring
  have hprod : z * conj z = (p : ℂ) := by
    simp only [z, map_div₀, map_ofNat, map_one, map_add, map_mul, Complex.conj_I, Complex.conj_ofReal]
    linear_combination (norm := ring) -(t : ℂ)^2 / 4 * Complex.I_sq + ht / 4
  have h := ultra z (conj z)
  rw [hsum, map_one] at h
  have hn : z * conj z ≠ 0 := by rw [hprod]; exact Nat.cast_ne_zero.mpr (by omega)
  have hz := pos z (left_ne_zero_of_mul hn)
  have hw := pos _ (right_ne_zero_of_mul hn)
  rw [← hprod, map_mul] at small
  have aux (x : ℂ) (a : 0 < v x) (b : 1 ≤ v (conj x)) (c : v x * v (conj x) < 1) :
      ∃ y : ℂ, v y ≤ 1 ∧ 1 < v (conj y) := by
    refine ⟨(conj x)⁻¹, ?_, ?_⟩
    · rw [map_inv₀]; exact inv_le_one_of_one_le₀ b
    · rw [map_inv₀, starRingEnd_self_apply, map_inv₀]
      exact (one_lt_inv₀ a).2 (by nlinarith)
  rcases le_max_iff.mp h with a | b
  · apply aux (conj z) hw <;> simp only [starRingEnd_self_apply]
    · exact a
    · rwa [mul_comm]
  · exact aux z hz b small

variable {V W : Type} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]

/-- Even a bounded same-place image of the integral module is impossible
when one integral input has nonzero output detected by a gauge. -/
theorem unboundedImage (v : ℂ →*₀ ℝ) (escape : ∃ a : ℂ, v a ≤ 1 ∧ 1 < v (conj a))
    (L : Set V) (closed : ∀ a : ℂ, v a ≤ 1 → ∀ x ∈ L, a • x ∈ L)
    (J : V → W) (anti : ∀ a : ℂ, ∀ x, J (a • x) = conj a • J x)
    (g : W → ℝ) (hom : ∀ a : ℂ, ∀ y, g (a • y) = v a * g y)
    (x : V) (hx : x ∈ L) (nonzero : 0 < g (J x)) (B : ℝ) :
    ∃ y ∈ L, B < g (J y) := by
  obtain ⟨a, ha, hb⟩ := escape
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (B / g (J x)) hb
  have h : ∀ k : ℕ, a ^ k • x ∈ L := by
    intro k
    induction k with
    | zero => simpa using hx
    | succ k ih => rw [pow_succ', mul_smul]; exact closed a ha _ ih
  refine ⟨_, h n, ?_⟩
  rw [anti, map_pow, hom, map_pow]
  exact (div_lt_iff₀ nonzero).mp hn

/-- A scalar of nonreal character prevents an antilinear symmetry from
commuting with the action on that nonzero character space. -/
theorem characterObstruction (J : V → V)
    (anti : ∀ a : ℂ, ∀ x, J (a • x) = conj a • J x)
    (c : ℂ) (hc : conj c ≠ c) (x : V) (hx : J x ≠ 0) :
    J (c • x) ≠ c • J x := by
  rw [anti]
  exact (smul_left_injective ℂ hx).ne hc

#print axioms escapingScalar
#print axioms unboundedImage
#print axioms characterObstruction
end ThetaPairing
