import MinorLength
import ThetaFamilyProducer
noncomputable section
open NumberField IsDedekindDomain Module
open Formalism.MainNotions.WeightAlgebra Formalism.BasicNotions
namespace Formalism.MainNotions.Gaps.EtaleWeightGaps

variable {D : D7} {B : WeightFamilies.Prov D} {P : ModuliIntegralCharts.Prov D} {j : ℕ}
variable (X : PJ D B P j) (S : Scal B) (ka wL wF : WeightFamilies.Wt D j)
  (T : ℕ) (la : HeightOneSpectrum (𝓞 B.KO)) (e : ℕ) (r : ℝ)

def PlaceMinors : Prop :=
  let M := T0.MW X ka la
  let N := T0.ThW X S ka wL wF T la
  let π := unif X la
  ∀ (h : N ≤ M) (n : ℕ) (b : Basis (Fin n) (X.Ol la) N) (a : Basis (Fin n) (X.Ol la) M)
    (_ : Basis (Fin n) (X.Ol la) (LocalMinor.augmented M N π e)),
    LocalMinor.MinorBound h b a π e ⌊r⌋₊

theorem minors_of_depth (hf : thetaExcess X S ka wL wF T la e ≠ ⊤)
    (hb : ((thetaExcess X S ka wL wF T la e).toNat : ℝ) ≤ r) :
    PlaceMinors X S ka wL wF T la e r := by
  intro h n b a c
  apply (LocalMinor.minors_iff_length h b a _ (unif_irreducible X la) e _ c).2
  change thetaExcess X S ka wL wF T la e ≤ (⌊r⌋₊ : ℕ)
  rw [← ENat.natCast_toNat hf]
  exact_mod_cast Nat.le_floor hb

private def latticeBasis (O K V : Type) [CommRing O] [IsDomain O] [IsDiscreteValuationRing O]
    [Field K] [Algebra O K] [IsFractionRing O K] [AddCommGroup V] [Module K V] [Module O V]
    [IsScalarTower O K V] [FiniteDimensional K V] (L : Submodule O V)
    (hL : Formalism.LatticeIndexTer.IsLat O K V L) : Basis (Fin (finrank K V)) O L := by
  classical
  letI : Submodule.IsLattice K L := ⟨hL.1,hL.2⟩
  let b := Module.Free.chooseBasis O L
  exact b.reindex (Fintype.equivFinOfCardEq (Module.finrank_eq_card_basis (b.extendOfIsLattice K)).symm)

theorem depth_of_minors (hr : 0 ≤ r) (bounds : PlaceMinors X S ka wL wF T la e r)
    (hM : Submodule.IsLattice B.KO (B.Mlat j ka)) (hΘ : X.Theta S ka wL wF T ≤ X.Msup ka)
    (hsp : Submodule.span B.KO (X.Thc S.sK ka : Set (B.Cusp j ka)) = ⊤) :
    ((thetaExcess X S ka wL wF T la e).toNat : ℝ) ≤ r := by
  classical
  let M := T0.MW X ka la
  let N := T0.ThW X S ka wL wF T la
  let V := ↥(T0.WL X ka la)
  let O := X.Ol la
  let K := X.Kl la
  let A := LocalMinor.augmented M N (unif X la) e
  have h := inLat_of X S ka wL wF T la hM hΘ hsp
  letI : FiniteDimensional K V := T0.finDim_of_isLat _ h.1
  have incl : N ≤ M := Submodule.comap_mono (Submodule.span_mono (Set.image_mono hΘ))
  have hA : Formalism.LatticeIndexTer.IsLat O K V A := by
    refine ⟨(h.1.1.map _).sup h.2.1, top_unique ?_⟩
    rw [← h.2.2]
    exact Submodule.span_mono (SetLike.coe_subset_coe.mpr le_sup_right)
  have hb : thetaExcess X S ka wL wF T la e ≤ (⌊r⌋₊ : ℕ) :=
    (LocalMinor.minors_iff_length incl (latticeBasis O K V N h.2) (latticeBasis O K V M h.1) _ (unif_irreducible X la)
      e _ (latticeBasis O K V A hA)).1 (bounds incl _ _ _ (latticeBasis O K V A hA))
  exact (show ((thetaExcess X S ka wL wF T la e).toNat : ℝ) ≤ (⌊r⌋₊ : ℕ) by
    exact_mod_cast ENat.toNat_le_of_le_natCast hb).trans (Nat.floor_le hr)
end Formalism.MainNotions.Gaps.EtaleWeightGaps
