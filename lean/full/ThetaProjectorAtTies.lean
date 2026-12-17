import ThetaPairAssembly
import ThetaRowPackages
import ThetaDepthPairs
import ThetaTieRows
import ThetaRunRows
import ThetaTieParameters
import Development.AbelianVarietyTheory.Proofs.DivisorProofs.HasIndexBoundOfRuns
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

set_option synthInstance.maxHeartbeats 200000
set_option maxHeartbeats 1200000 in
theorem exists_projector_bound_of_ties : ∃ x₁ : ℝ, ∀ CK : ℝ, ∀ (D : D7) (G : Type) [Group G] [Fintype G] (Pl0 T0 : Type) (A : FamIn D.what₂.LL G Pl0 T0 D.R.m) (J : CoreJ D) [Algebra J.Q.c.F D.what₂.LL] (R : RealDat D A J.Q.c.F) (F : Face D A) (κ : ∀ i : Fin D.R.m, WeightFamilies.Wt D ((i : ℕ) + 1)) (v₀ : ∀ (i : Fin D.R.m) (σ : D.what₂.LL →+* ℂ), (R.MW i σ).Vec) (fw : FWTie J R κ v₀) (L : SizeData₂ D) (Pm : ParameterChoice' D L) (Tp : ParamsT D L Pm) (hK : DV.KapDef D) (EX : ErrX D) (r : TwoRuns J G) (c : OnConst) (O : OnObj ((R.toCx F).data F.cr false) (Mir R) c), IsRec Tp hK EX F fw r O → CoreTies L EX J R → OwnPin r → RunsHold Tp hK EX CK r → PageNum Tp x₁ → LeafSup O → LeafSpan O → O.b = L.sc.b →
    ∃ a r1 r2, DepthPairs ({ O with Th1 := O.Th, a := a, r1 := r1, r2 := r2, de2 := L.de2 } : OnObj ((R.toCx F).data F.cr false) (Mir R) c) := by
  obtain ⟨x₁, front⟩ := CoreWit.exists_two_row_packages
  refine ⟨x₁, ?_⟩
  intro CK D G _ _ Pl0 T0 A J inst R F κ v₀ fw L Pm Tp hK EX r c O hO hcT hown hR hpage hS hSp hb
  obtain rfl : κ = fun i : Fin D.R.m => kaR Tp hK ((i : ℕ) + 1) := funext hO.kap
  obtain ⟨hc, hinj, z, act, y, ht⟩ := hO.tied
  obtain ⟨st, hd⟩ := hO.depth
  let _ := hostAlg D
  obtain rfl : st = J.toCore.Q.H.starRing := starRing_eq _ _ hd.star_eq
  let _ := J.toCore.Q.H.starRing
  let _ : ∀ s : RunData J, Algebra s.full.J.Q.c.F D.what₂.LL := fun _ => inst
  let _ : ∀ (s : RunData J) (h : LawsP s.full.toTop), Algebra (recB h.toLawsCore).KO D.what₂.LL := fun _ _ => inst
  choose a ha using fun (v : HeightOneSpectrum (𝓞 D.what₂.LL)) (i : Fin D.R.m) => Formalism.MainNotions.Gaps.LocalGlobalPassage.exists_vw_eq v (O.E v i)
  have key : ∀ (q : Prop) (i : Fin D.R.m), ∃ ρ : HeightOneSpectrum (𝓞 D.what₂.LL) → ℝ, (∀ v, 0 ≤ ρ v) ∧
      (∀ S' : Finset (HeightOneSpectrum (𝓞 D.what₂.LL)),
        ∑ v ∈ S', Formalism.DivisionValues.lw v * ρ v ≤ (O.nZ i : ℝ) * (D.R.f * D.R.m * L.sc.b * L.de2)) ∧
      ∀ v, (Formalism.EigenvalueLevelCeiling.plc v = D.host.pde ↔ q) → IsLatIn ⊤ (O.Th v i) →
        (lix v (sc (a v i) (O.Ms i) ⊔ O.Th v i) (O.Th v i) : ℝ) ≤ ρ v := by
    intro q i
    by_cases hq : ∃ v₁ : HeightOneSpectrum (𝓞 D.what₂.LL), (Formalism.EigenvalueLevelCeiling.plc v₁ = D.host.pde ↔ q)
    · obtain ⟨v₁, hv₁⟩ := hq
      let h := (hO.ok.laws v₁).p
      let j := (i : ℕ) + 1
      let X := recPJ h j (inR_succ i)
      let ka := kaR Tp hK j
      let wL := lR Tp hK j
      let wF := fR Tp hK j
      let S := scalOfP (recB h.toLawsCore) hinj EX (ownAt D v₁) ka wL wF Tp.TO
      have par := selector_parameters_of_ties D G Pl0 T0 A J R F _ v₀ fw L Pm Tp hK EX r hcT hO.ok hown
      have package := front D G J r EX L Pm Tp hK par hpage hcT.small v₁ h hinj j (inR_succ i)
      obtain ⟨ρ, hr0, hrSum, hrLoc⟩ := @exists_rem_of_rows D (recB hc) _ j X hinj EX (ownAt D v₁) ka wL wF Tp.TO (GlobalTheory.RunJoin.nusR h j wL) D.R.f D.R.m L.sc.b L.de2 _ _ _ _ inst _ _ _ _ _ _ _ _ _ _ _ _
        (ht v₁ i).1.toFormTieK (hS i).1 starRingOfComm package _ _ _ _ _ _ _ _ _ _ (hR v₁ h hinj j (inR_succ i)).1
      refine ⟨ρ, hr0, hrSum, ?_⟩
      intro v hv hLv
      have e1 : r.used v = r.used v₁ := by
        unfold TwoRuns.used
        exact if_congr (hv.trans hv₁.symm) rfl rfl
      have e2 : ownAt D v = ownAt D v₁ := by
        unfold ownAt
        exact if_congr (hv.trans hv₁.symm) rfl rfl
      have h3 := (ht v i).1.toFormTieK
      have h4 := (hO.ok.laws v).p
      have h5 : ∀ (s : RunData J) (h' : LawsP s.full.toTop) (p' : ℕ), s = r.used v₁ → p' = ownAt D v₁ →
          letI : Algebra (recB h'.toLawsCore).KO D.what₂.LL := inst
          FormTieK (recPJ h' ((i : ℕ) + 1) (inR_succ i)) hinj EX p' (kaR Tp hK ((i : ℕ) + 1)) (lR Tp hK ((i : ℕ) + 1))
            (fR Tp hK ((i : ℕ) + 1)) Tp.TO O v i (z i) (act i) →
          letI : Algebra (recB (hO.ok.laws v₁).p.toLawsCore).KO D.what₂.LL := inst
          FormTieK (recPJ (hO.ok.laws v₁).p ((i : ℕ) + 1) (inR_succ i)) hinj EX (ownAt D v₁) (kaR Tp hK ((i : ℕ) + 1))
            (lR Tp hK ((i : ℕ) + 1)) (fR Tp hK ((i : ℕ) + 1)) Tp.TO O v i (z i) (act i) := by
        rintro _ _ _ rfl rfl h
        exact h
      have tie := h5 _ h4 _ e1 e2 h3
      have he := nusR_le_eLam Tp hK EX (r.used v₁).full.toTop h j (inR_succ i) (v.under (𝓞 J.Q.c.F))
      apply hrLoc v tie hLv _ (ha v i).1 _ he
      rw [(ha v i).2, hd.E_eq]
      rw [← Formalism.MainNotions.Gaps.LocalGlobalPassage.ram_eq]
      exact le_of_eq (Int.natCast_mul _ _).symm
    · refine ⟨fun _ => 0, fun _ => le_rfl, fun S' => ?_, fun v hv => absurd ⟨v, hv⟩ hq⟩
      have h1 := L.thickDensity_pos
      have h2 : 0 < L.sc.b := Real.exp_pos _
      simp only [mul_zero, Finset.sum_const_zero]
      positivity
  refine ⟨a, depthPairs_of_classes O hSp L.de2 L.thickDensity_pos.le L.thickDensity_le_one a ha ?_⟩
  rw [hO.pde_eq, hd.f_eq, hd.m_eq, hb]
  exact key

end GlobalTheory.BigOn

end

#print axioms GlobalTheory.BigOn.exists_projector_bound_of_ties
