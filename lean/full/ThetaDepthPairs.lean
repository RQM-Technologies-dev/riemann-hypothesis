import Formalism.LocalToGlobal.IndefiniteForms.IndefiniteTree.ExampleSatisfiesConditionsAtFive
import Formalism.MirabolicMackeyTheory.MirabolicMackeyProofs.ThreeForms

noncomputable section
open Module NumberField IsDedekindDomain Formalism.DivisionValues Formalism.EigenvalueLevelCeiling Formalism.L2.Indef
namespace Formalism.L2.Indef.Tree
variable {K : Type} [Field K] [NumberField K] [StarRing K] {Bs : DefBase K} {Df : DefSide Bs}
  {S : IndefData Df} {P : Type} [Group P] [Finite P] {c : OnConst}
def DepthPairs (O : OnObj S P c) : Prop :=
  (AtPair S fun v => ∀ j, IsLatIn ⊤ (O.Th1 v j) ∧ O.Th1 v j ≤ O.Th v j ∧ O.a v j ≠ 0 ∧
    vw v (O.a v j) = (O.E v j : ℤ) ∧
    ((lix v (sc (O.a v j) (O.Ms j) ⊔ O.Th1 v j) (O.Th1 v j) : ℝ) ≤ O.r v j)) ∧
  0 ≤ O.de2 ∧ O.de2 ≤ 1 ∧ (∀ v j, 0 ≤ O.r1 v j ∧ 0 ≤ O.r2 v j) ∧
  ∀ j, ∀ S' : Finset (HeightOneSpectrum (𝓞 K)),
    ∑ v ∈ S', lw v * O.r1 v j ≤ (O.nZ j : ℝ) * (O.f * O.m * O.b * O.de2) ∧
    ∑ v ∈ S', lw v * O.r2 v j ≤ (O.nZ j : ℝ) * (O.f * O.m * O.b * O.de2)

/-- Expose the public subspace interface using the same two row fields. -/
theorem cuts_of_depth_pairs (O : OnObj S P c) (sup : LeafSup O) (stable : LeafLemmaS O)
    (h : DepthPairs O) : LatticeIndexBoundAtPairs O := by
  refine ⟨?_, h.2⟩
  have one (v : HeightOneSpectrum (𝓞 K)) (j : Bs.J)
      (hm : IsLatIn ⊤ (O.Th1 v j)) (ht : O.Th1 v j ≤ O.Th v j)
      (ha : O.a v j ≠ 0) (hv : vw v (O.a v j) = (O.E v j : ℤ))
      (hd : (lix v (sc (O.a v j) (O.Ms j) ⊔ O.Th1 v j) (O.Th1 v j) : ℝ) ≤ O.r v j)
      (hsub : O.Th v j ≤ O.Ms j) :
      ∀ W : Submodule K (Fin (O.nZ j) → K), (lix v (cut W (O.Ms j)) (cut W (O.Th1 v j)) : ℝ) ≤
        (O.E v j : ℝ) * (finrank K W : ℝ) + O.r v j := by
    have inc := ht.trans hsub
    rw [three_forms_sum K _ v _ _ (sup j).1 hm inc _ ha (hv ▸ Int.natCast_nonneg _)] at hd
    exact (three_forms K _ v _ _ (sup j).1 hm inc _ _ _ ha hv).mpr hd
  intro w hw
  constructor <;> intro j
  · obtain ⟨hm, ht, ha, hv, hd⟩ := (h.1 w hw).1 j
    exact ⟨hm, ht, ha, hv, one _ _ hm ht ha hv hd ((stable w hw).1 j).1⟩
  · obtain ⟨hm, ht, ha, hv, hd⟩ := (h.1 w hw).2 j
    exact ⟨hm, ht, ha, hv, one _ _ hm ht ha hv hd ((stable w hw).2 j).1⟩
end Formalism.L2.Indef.Tree
