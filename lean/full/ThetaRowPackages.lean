import ThetaHypRows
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

theorem exists_rem_of_rows {D : D7} {B : WeightFamilies.Prov D} {P6 : ModuliIntegralCharts.Prov D}
    {j : ℕ} {X : PJ D B P6 j} {hinj : Function.Injective D.what₂.OtoLL} {EX : ErrX D} {p : ℕ}
    {ka wL wF : WeightFamilies.Wt D j} {T : ℕ} {nus : HeightOneSpectrum (𝓞 B.KO) → ℝ} {b₁ b₂ b₃ b₄ : ℝ}
    {K : Type} [Field K] [NumberField K] [StarRing K] [Algebra B.KO K]
    {Bs : DefBase K} {Df : DefSide Bs} {S : IndefData Df} {U : Type} [Group U] [Finite U] {oc : OnConst}
    {O : OnObj S U oc} {v₁ : HeightOneSpectrum (𝓞 K)} {i : Bs.J}
    {z : (Fin (O.nZ i) → K) ≃ₗ[K] K ⊗[B.KO] B.Cusp j ka} {act : U → B.Cusp j ka → B.Cusp j ka}
    (ht : FormTieK X hinj EX p ka wL wF T O v₁ i z act) (hS : IsLatIn (K := K) ⊤ (O.Ms i))
    [StarRing B.KO]
    (package : ∃ base : HeightOneSpectrum (𝓞 B.KO) → ℝ, (∀ w, 0 ≤ base w) ∧
      Summable (fun w => base w * X.lN w) ∧
      (∑' w, base w * X.lN w) ≤ X.rk ka (B.Mlat j ka) * b₁ * b₂ * b₃ * b₄ ∧
      FamilyRowBound X (scalOfP B hinj EX p ka wL wF T) ka wL wF T nus base)
    {large₂ : SizeData₂ D} {H : KHyp} {C2 A2 CR Bx CT hzero : ℝ} {nP nW : ℕ}
    (hyp : HypC large₂ X H C2 A2 CR Bx CT (scalOfP B hinj EX p ka wL wF T) ka wL wF T nP nW hzero nus) :
    ∃ ρ : HeightOneSpectrum (𝓞 K) → ℝ,
    (∀ v, 0 ≤ ρ v) ∧ (∀ places : Finset _, ∑ v ∈ places, Formalism.DivisionValues.lw v * ρ v ≤
      (O.nZ i : ℝ) * (b₁ * b₂ * b₃ * b₄)) ∧
    ∀ v, FormTieK X hinj EX p ka wL wF T O v i z act → IsLatIn (K := K) ⊤ (O.Th v i) →
      ∀ a : K, a ≠ 0 → ∀ e : ℕ, (T : ℝ) * nus (v.under (𝓞 B.KO)) ≤ e →
      (v.asIdeal.ramificationIdx (𝓞 B.KO) : ℤ) * e ≤ vw v a →
      (lix v (sc a (O.Ms i) ⊔ O.Th v i) (O.Th v i) : ℝ) ≤ ρ v := by
  obtain ⟨base, h0, hs, hb, rows⟩ := package
  exact ⟨_, rem_of_hyp_rows ht hS base h0 hs hb rows hyp⟩
end GlobalTheory.BigOn
end
noncomputable section
open NumberField IsDedekindDomain
open Formalism.BasicNotions Formalism.MainNotions Formalism.L2.Pj Formalism.L2.DIV Formalism.IndefR Formalism.IndefR.Links Formalism.IndefR.FWT
open Formalism.MainNotions.WeightAlgebra Formalism.MainNotions.DIV.Cons Formalism.MainNotions.Gaps Formalism.MainNotions.Gaps.EtaleWeightGaps
open GlobalTheory.RunJoin GlobalTheory.RunIn GlobalTheory.FinalJoin GlobalTheory.FinalJoin2 GlobalTheory.RealIndexBound

open Module ScalarPassage Formalism.EigenvalueLevelCeiling Formalism.DivisionValues Formalism.MainNotions.Gaps.LocalGlobalPassage
namespace GlobalTheory.BigOn.CoreWit
/-- On the common page window, each occupied selector keeps its chosen local points. -/
theorem exists_two_row_packages : ∃ x₁ : ℝ, ∀ (D : D7) (G : Type) (J : CoreJ D) (r : TwoRuns J G) (EX : ErrX D) (L : SizeData₂ D)
    (Pm : ParameterChoice' D L) (Tp : ParamsT D L Pm) (hK : DV.KapDef D),
    (∀ v j, InR D j → ParOK (r.used v).full.toTop EX (ownAt D v) j) → PageNum Tp x₁ → FieldSmall D L →
      ∀ v (h : LawsP (r.used v).full.toTop) (hinj : Function.Injective D.what₂.OtoLL) (j : ℕ) (hj : InR D j),
      let X := recPJ h j hj
      let ka := kaR Tp hK j
      let wL := lR Tp hK j
      let wF := fR Tp hK j
      let S := scalOfP (recB h.toLawsCore) hinj EX (ownAt D v) ka wL wF Tp.TO
      ∃ allowance : HeightOneSpectrum (𝓞 (recB h.toLawsCore).KO) → ℝ,
        (∀ la, 0 ≤ allowance la) ∧ Summable (fun la => allowance la * X.lN la) ∧
        (∑' la, allowance la * X.lN la) ≤ X.rk ka ((recB h.toLawsCore).Mlat j ka) * D.R.f * D.R.m * L.sc.b * L.de2 ∧
        FamilyRowBound X S ka wL wF Tp.TO (nusR h j wL) allowance := by
  obtain ⟨x₁, hrun⟩ := exists_two_run_rows
  refine ⟨x₁, ?_⟩
  intro D G J r EX L Pm Tp hK hp hn hF v h hinj j hj
  obtain ⟨n, C, fam, pts, h0, hs, hb, hd⟩ := hrun D G J r EX L Pm Tp hK hp hn hF v h hinj j hj
  exact ⟨_, h0, hs, hb, hd⟩
end GlobalTheory.BigOn.CoreWit
end
