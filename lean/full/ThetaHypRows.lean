import ThetaTieRows
set_option autoImplicit false

noncomputable section

open NumberField IsDedekindDomain Module
open Formalism.BasicNotions Formalism.MainNotions Formalism.MainNotions.DIV.Cons Formalism.L2.Pj Formalism.DivisionValues Formalism.EigenvalueLevelCeiling Formalism.L2.DIV Formalism.L2.Indef Formalism.L2.Indef.Tree Formalism.IndefR Formalism.IndefR.Links
open Formalism.IndefR.Cx Formalism.IndefR.FWT Formalism.BasicNotions.TH Formalism.MainNotions.GlobalTheoryTheory.GenusMassVolumes Formalism.L2.Theta
open GlobalTheory.OntoChain GlobalTheory.RealIndexBound GlobalTheory.OnTies GlobalTheory.FormTies GlobalTheory.BigOn
attribute [local instance] Formalism.BasicNotions.Host.cmStar
open scoped TensorProduct

open Formalism.MainNotions.WeightAlgebra Formalism.MainNotions.Gaps.EtaleWeightGaps
namespace GlobalTheory.BigOn

theorem rem_of_hyp_rows {D : D7} {B : WeightFamilies.Prov D} {P6 : ModuliIntegralCharts.Prov D}
    {j : ℕ} {X : PJ D B P6 j} {hinj : Function.Injective D.what₂.OtoLL} {EX : ErrX D} {p : ℕ}
    {ka wL wF : WeightFamilies.Wt D j} {T : ℕ} {nus : HeightOneSpectrum (𝓞 B.KO) → ℝ} {b₁ b₂ b₃ b₄ : ℝ}
    {K : Type} [Field K] [NumberField K] [StarRing K] [Algebra B.KO K]
    {Bs : DefBase K} {Df : DefSide Bs} {S : IndefData Df} {U : Type} [Group U] [Finite U] {oc : OnConst}
    {O : OnObj S U oc} {v₁ : HeightOneSpectrum (𝓞 K)} {i : Bs.J}
    {z : (Fin (O.nZ i) → K) ≃ₗ[K] K ⊗[B.KO] B.Cusp j ka} {act : U → B.Cusp j ka → B.Cusp j ka}
    (ht : FormTieK X hinj EX p ka wL wF T O v₁ i z act) (hS : IsLatIn (K := K) ⊤ (O.Ms i))
    [StarRing B.KO] (base : HeightOneSpectrum (𝓞 B.KO) → ℝ) (h0 : ∀ w, 0 ≤ base w)
    (hs : Summable (fun w => base w * X.lN w))
    (hb : ∑' w, base w * X.lN w ≤ X.rk ka (B.Mlat j ka) * b₁ * b₂ * b₃ * b₄)
    (rows : FamilyRowBound X (scalOfP B hinj EX p ka wL wF T) ka wL wF T nus base)
    {large₂ : SizeData₂ D} {H : KHyp} {C2 A2 CR Bx CT hzero : ℝ} {nP nW : ℕ}
    (hyp : HypC large₂ X H C2 A2 CR Bx CT (scalOfP B hinj EX p ka wL wF T) ka wL wF T nP nW hzero nus) :
    let ρ := fun (v : HeightOneSpectrum (𝓞 K)) => (v.asIdeal.ramificationIdx (𝓞 B.KO) : ℝ) * base (v.under (𝓞 B.KO))
    (∀ v, 0 ≤ ρ v) ∧ (∀ places : Finset _, ∑ v ∈ places, Formalism.DivisionValues.lw v * ρ v ≤
      (O.nZ i : ℝ) * (b₁ * b₂ * b₃ * b₄)) ∧
    ∀ v, FormTieK X hinj EX p ka wL wF T O v i z act → IsLatIn (K := K) ⊤ (O.Th v i) →
      ∀ a : K, a ≠ 0 → ∀ e : ℕ, (T : ℝ) * nus (v.under (𝓞 B.KO)) ≤ e →
      (v.asIdeal.ramificationIdx (𝓞 B.KO) : ℤ) * e ≤ vw v a →
      (lix v (sc a (O.Ms i) ⊔ O.Th v i) (O.Th v i) : ℝ) ≤ ρ v := by
  exact rem_of_rows ht hS base h0 hs hb rows (theta_le_msup_of_hypC X _ hyp) (span_Thc_of_hypC hyp).2.2

end GlobalTheory.BigOn
end
