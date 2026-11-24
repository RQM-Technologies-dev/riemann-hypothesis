import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Card
import Mathlib.NumberTheory.Zsqrtd.GaussianInt

/- Split-prime valuations of diagonal Gaussian integral blocks.
An entry with exponents (a,b) is (2+i)^a (2-i)^b. A diagonal minor
on I is the product on I. Every nonprincipal square minor is zero. -/
namespace ExteriorPowerDepth
open Finset
/-- For a labelled local Smith profile, exterior determinantal valuations d(k)
are the minima of sums over k axes. The complementary-minor inequality uses
exactly the same allowance as the coordinate cuts, in arbitrary rank. -/
theorem cuts_iff_complementary_minors {ι : Type*} [Fintype ι] [DecidableEq ι]
    (a : ι → ℕ) (d : ℕ → ℕ) (e r : ℕ)
    (lower : ∀ J : Finset ι, d J.card ≤ ∑ i ∈ J, a i)
    (attained : ∀ k ≤ Fintype.card ι, ∃ J : Finset ι, J.card = k ∧ ∑ i ∈ J, a i = d k) :
    (∀ I : Finset ι, ∑ i ∈ I, a i ≤ e * I.card + r) ↔
    ∀ k ≤ Fintype.card ι, ∑ i, a i ≤ d k + e * (Fintype.card ι - k) + r := by
  constructor
  · intro h k hk
    obtain ⟨J, hcard, hsum⟩ := attained k hk
    have cut := h Jᶜ
    rw [Finset.card_compl, hcard] at cut
    have total := Finset.sum_add_sum_compl J a
    omega
  · intro h I
    have bound := h Iᶜ.card (Finset.card_le_univ _)
    have card : Fintype.card ι - Iᶜ.card = I.card := by
      rw [Finset.card_compl]
      have := I.card_le_univ
      omega
    rw [card] at bound
    have minimum := lower Iᶜ
    have total := Finset.sum_add_sum_compl I a
    omega

abbrev Profile := Fin 3 → ℕ
abbrev Block := Bool → Profile

def minorVal (a : Profile) (I : Finset (Fin 3)) : ℕ := ∑ i ∈ I, a i

/-- Minimum valuation among rank-k minors; k is a valid exterior degree. -/
def idealVal (a : Profile) (k : Fin 4) : ℕ :=
  ((univ : Finset (Fin 3)).powersetCard k.val).fold min (minorVal a univ) (minorVal a)

def pairedMinor (A : Block) (I : Finset (Fin 3)) :=
  minorVal (A false) I + minorVal (A true) I

def pairedIdeal (A : Block) (k : Fin 4) :=
  idealVal (A false) k + idealVal (A true) k

def excess (a : Profile) (e : ℕ) := ∑ i, (a i - e)

def Cuts (a : Profile) (e r : ℕ) : Prop :=
  ∀ I : Finset (Fin 3), minorVal a I ≤ e * I.card + r

def first : Block := fun b => if b then ![6,3,3] else ![0,3,3]
def second : Block := fun b => if b then ![5,5,2] else ![1,1,4]

/-- Coefficients on the standard wedge basis, evaluated in the Gaussian integers. -/
def gaussianMinor (A : Block) (I : Finset (Fin 3)) : GaussianInt :=
  ∏ i ∈ I, (⟨2,1⟩ : GaussianInt) ^ A false i * (⟨2,-1⟩ : GaussianInt) ^ A true i

def primeAt (b : Bool) : GaussianInt := if b then ⟨2,-1⟩ else ⟨2,1⟩

private def residueNumerator (b : Bool) (z : GaussianInt) : ℤ :=
  if b then z.re + 2*z.im else z.re - 2*z.im

private theorem residue_of_multiple (b : Bool) (z : GaussianInt) :
    (5 : ℤ) ∣ residueNumerator b (primeAt b * z) := by
  cases b
  · refine ⟨-z.im, ?_⟩
    change (2*z.re + (-1)*1*z.im) - 2*(2*z.im + 1*z.re) = _
    ring
  · refine ⟨z.im, ?_⟩
    change (2*z.re + (-1)*(-1)*z.im) + 2*(2*z.im + (-1)*z.re) = _
    ring

/-- Exact divisibility at each split Gaussian prime for every principal minor. -/
theorem exact_minor_orders (t b : Bool) (I : Finset (Fin 3)) :
    let A := if t then second else first
    let n := minorVal (A b) I
    (primeAt b)^n ∣ gaussianMinor A I ∧ ¬ (primeAt b)^(n+1) ∣ gaussianMinor A I := by
  let A := if t then second else first
  let n := minorVal (A b) I
  let unitPart := primeAt (!b) ^ minorVal (A (!b)) I
  change primeAt b ^ n ∣ gaussianMinor A I ∧ ¬ primeAt b ^ (n+1) ∣ gaussianMinor A I
  have factor : gaussianMinor A I = primeAt b ^ n * unitPart := by
    dsimp only [A,n,unitPart]
    revert I b t
    decide
  have nonzero : ¬ (5 : ℤ) ∣ residueNumerator b unitPart := by
    dsimp only [A,unitPart]
    revert I b t
    decide
  refine ⟨⟨unitPart, factor⟩, ?_⟩
  rintro ⟨c, hc⟩
  rw [factor, pow_succ, mul_assoc] at hc
  have hp : primeAt b ≠ 0 := by cases b <;> decide
  have eq := mul_left_cancel₀ (pow_ne_zero n hp) hc
  exact nonzero (eq ▸ residue_of_multiple b c)

theorem same_exterior_gram : ∀ I,
    gaussianMinor first I * star (gaussianMinor first I) =
      gaussianMinor second I * star (gaussianMinor second I) := by decide

theorem same_minor_norms : ∀ I, pairedMinor first I = pairedMinor second I := by decide
theorem same_ideal_norms : ∀ k, pairedIdeal first k = pairedIdeal second k := by decide
theorem same_local_determinants : ∀ b, minorVal (first b) univ = minorVal (second b) univ := by decide

theorem surviving_layers :
    (excess (first false) 3, excess (first true) 3) = (0,3) ∧
    (excess (second false) 3, excess (second true) 3) = (1,4) := by decide

def budget (b : Bool) : ℕ := if b then 3 else 0

theorem first_fits : ∀ b, Cuts (first b) 3 (budget b) := by
  unfold Cuts
  decide

theorem second_fails : ∀ b, ¬ Cuts (second b) 3 (budget b) := by
  unfold Cuts
  decide

/-- Reassigning the same combined budget cannot repair the two failing cuts. -/
theorem required_budget (r s : ℕ) (left : Cuts (second false) 3 r) (right : Cuts (second true) 3 s) :
    1 ≤ r ∧ 4 ≤ s := by
  have h := left {2}
  have g := right {0,1}
  have h₁ : minorVal (second false) {2} = 4 := by decide
  have h₂ : minorVal (second true) {0,1} = 10 := by decide
  have c : ({0,1} : Finset (Fin 3)).card = 2 := by decide
  rw [h₁, card_singleton] at h
  rw [h₂, c] at g
  omega

theorem weighted_gap (u v : ℝ) (hu : 0 ≤ u) (hv : 0 ≤ v) (r s : ℕ)
    (left : Cuts (second false) 3 r) (right : Cuts (second true) 3 s) :
    3*v + (u+v) ≤ u*r + v*s := by
  obtain ⟨hr, hs⟩ := required_budget r s left right
  have hr' : (1 : ℝ) ≤ r := by exact_mod_cast hr
  have hs' : (4 : ℝ) ≤ s := by exact_mod_cast hs
  calc
    _ = u*1 + v*4 := by ring
    _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_left hr' hu) (mul_le_mul_of_nonneg_left hs' hv)

/-- Even together, the paired invariants cannot transfer a valid
allowance unchanged across these diagonal blocks. -/
theorem no_transfer : ¬ (∀ A B : Block,
    (∀ I, gaussianMinor A I * star (gaussianMinor A I) = gaussianMinor B I * star (gaussianMinor B I)) →
    (∀ I, pairedMinor A I = pairedMinor B I) →
    (∀ k, pairedIdeal A k = pairedIdeal B k) →
    (∀ b, minorVal (A b) univ = minorVal (B b) univ) →
    (∀ b, Cuts (A b) 3 (budget b)) → ∀ b, Cuts (B b) 3 (budget b)) := by
  intro transfer
  exact second_fails false (transfer first second same_exterior_gram same_minor_norms same_ideal_norms
    same_local_determinants first_fits false)

end ExteriorPowerDepth
#print axioms ExteriorPowerDepth.cuts_iff_complementary_minors
#print axioms ExteriorPowerDepth.exact_minor_orders
#print axioms ExteriorPowerDepth.no_transfer
#print axioms ExteriorPowerDepth.weighted_gap
