import ThetaDepthPairs

noncomputable section
open Module NumberField IsDedekindDomain Formalism.DivisionValues Formalism.EigenvalueLevelCeiling Formalism.L2.Indef
namespace Formalism.L2.Indef.Tree

variable {K : Type} [Field K] [NumberField K] [StarRing K] {Bs : DefBase K} {Df : DefSide Bs}
  {S : IndefData Df} {P : Type} [Group P] [Finite P] {c : OnConst}

theorem depthPairs_of_classes (O : OnObj S P c) (sp : LeafSpan O) (d : ℝ) (hd : 0 ≤ d) (hd' : d ≤ 1)
    (a : HeightOneSpectrum (𝓞 K) → Bs.J → K) (ha : ∀ v i, a v i ≠ 0 ∧ vw v (a v i) = (O.E v i : ℤ))
    (classes : ∀ (q : Prop) (i : Bs.J), ∃ ρ : HeightOneSpectrum (𝓞 K) → ℝ,
      (∀ v, 0 ≤ ρ v) ∧
      (∀ places : Finset _, ∑ v ∈ places, lw v * ρ v ≤ (O.nZ i : ℝ) * (O.f * O.m * O.b * d)) ∧
      ∀ v, (plc v = O.pde ↔ q) → IsLatIn ⊤ (O.Th v i) →
        (lix v (sc (a v i) (O.Ms i) ⊔ O.Th v i) (O.Th v i) : ℝ) ≤ ρ v) :
    ∃ r₁ r₂, DepthPairs (c := c) { O with Th1 := O.Th, a := a, r1 := r₁, r2 := r₂, de2 := d } := by
  classical
  choose ρ h0 hsum hrow using classes
  refine ⟨fun v i => ρ False i v, fun v i => ρ True i v, ?_, hd, hd',
    fun v i => ⟨h0 _ i v, h0 _ i v⟩, fun i places => ⟨hsum _ i places, hsum _ i places⟩⟩
  have row (v) (i) (lat : IsLatIn ⊤ (O.Th v i)) :
      (lix v (sc (a v i) (O.Ms i) ⊔ O.Th v i) (O.Th v i) : ℝ) ≤
        (if plc v = O.pde then ρ True i v else ρ False i v) := by
    split_ifs with h
    · exact hrow True i v (iff_true_intro h) lat
    · exact hrow False i v (iff_false_intro h) lat
  intro w hw
  constructor <;> intro i
  · have lat := ((sp w hw).1 i).1
    exact ⟨lat, le_rfl, (ha _ i).1, (ha _ i).2, row _ i lat⟩
  · have lat := ((sp w hw).2 i).1
    exact ⟨lat, le_rfl, (ha _ i).1, (ha _ i).2, row _ i lat⟩

end Formalism.L2.Indef.Tree
