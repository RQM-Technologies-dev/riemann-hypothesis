import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.SpecialFunctions.Exp

/- One-lift algebra, independent of the particular theta realization. -/
namespace RelativeTheta
open Matrix
noncomputable section
variable {n t : Type*}

abbrev Pair (i : Type*) := (i → ℂ) × (i → ℂ)

def J (v : Pair n) : Pair n := (-star v.2, star v.1)

variable [Fintype t]

def doubled (M : Matrix n t ℂ) (v : Pair t) : Pair n :=
  (M.mulVec v.1, star (M.mulVec (star v.2)))

theorem J_sq (v : Pair n) : J (J v) = -v := by
  ext <;> simp [J]

theorem J_anti (a : ℂ) (v : Pair n) : J (a • v) = star a • J v := by
  ext <;> simp [J, star_smul]

theorem intertwine (M : Matrix n t ℂ) (v : Pair t) :
    doubled M (J v) = J (doubled M v) := by
  simp [doubled, J, Matrix.mulVec_neg]

variable [Fintype n] [DecidableEq n]

/-- B is the lift Gram matrix and M is the mixed map. This is the
coordinate form in the lift basis, not an orthonormal basis. -/
def relative (h : ℂ) (B : Matrix n n ℂ) (M : Matrix n t ℂ) :=
  B⁻¹ * (h • (M * M.conjTranspose))

/-- The transfer lives on the comparison table space. -/
def transfer (h : ℂ) (B : Matrix n n ℂ) (M : Matrix n t ℂ) :=
  M.conjTranspose * B⁻¹ * (h • M)

theorem swap (h : ℂ) (B : Matrix n n ℂ) (M : Matrix n t ℂ) :
    transfer h B M * M.conjTranspose = M.conjTranspose * relative h B M := by
  simp only [relative, transfer, Matrix.mul_assoc, Matrix.mul_smul, Matrix.smul_mul]

/-- W is any basis matrix of the common image and F reads coordinates
there. The restricted transfer needs no complementary eigenvectors. -/
theorem fixed_det (h : ℂ) (B : Matrix n n ℂ) (M : Matrix n t ℂ)
    (W : Matrix t n ℂ) (F : Matrix n t ℂ)
    (rangeId : W * (F * M.conjTranspose) = M.conjTranspose)
    (basis : (F * M.conjTranspose).det ≠ 0) :
    (F * transfer h B M * W).det = (relative h B M).det := by
  have e : (F * transfer h B M * W) * (F * M.conjTranspose) =
      (F * M.conjTranspose) * relative h B M := by
    rw [Matrix.mul_assoc _ W, rangeId, Matrix.mul_assoc, swap, Matrix.mul_assoc]
  have det := congrArg Matrix.det e
  rw [det_mul, det_mul, mul_comm (F * M.conjTranspose).det] at det
  exact mul_right_cancel₀ basis det

theorem factor (h γ : ℂ) (B : Matrix n n ℂ) (A : Matrix n t ℂ)
    (hb : IsUnit B.det) :
    B.det * (relative h B (γ • A)).det =
      (γ * star γ)^Fintype.card n * (h • (A * A.conjTranspose)).det := by
  rw [relative, det_mul, ← mul_assoc, mul_comm B.det, det_nonsing_inv_mul_det B hb,
    one_mul, conjTranspose_smul, Matrix.smul_mul, Matrix.mul_smul, smul_smul γ (star γ),
    smul_comm h (γ * star γ), det_smul]

/-- Direct mixed formula. C₀ and C₁ denote the relative determinants.
Q is the common comparison factor, and g is the squared scalar norm. -/
theorem ratio {v₀ v₁ c₀ c₁ g₀ g₁ q : ℂ} (d : ℕ)
    (h₀ : v₀*c₀ = g₀^d*q) (h₁ : v₁*c₁ = g₁^d*q)
    (hc : c₀ ≠ 0) (hg : g₁ ≠ 0) (hv : v₁ ≠ 0) :
    v₀/v₁ = (c₁/c₀)*(g₀/g₁)^d := by
  rw [div_pow]
  field_simp
  linear_combination g₁^d * h₀ - g₀^d * h₁

open Filter Finset Real

/-- HeightLe with the local absolute values and indexing map explicit.
No assumption that the selected base is among the finite places. -/
def Height {ι : Type*} (p : ι → ℕ) (v : ι → ℂ →*₀ ℝ) (c : ℝ) (y : ι → ℂ) :=
  ∃ (H : ℂ) (a : ℝ) (e : ℕ → ℝ), H ≠ 0 ∧
    (∀ σ : ℂ ≃+* ℂ, ‖σ H‖ ≤ exp a) ∧
    (∀ i, v i (H * y i) ≤ exp (e (p i))) ∧
    ∀ᶠ N in atTop, a + ∑ l ∈ range N with l.Prime, e l ≤ c

/-- Direct witness c₀ H^d for the inverse volume ratio. Local costs are
combined before taking the sum. Only the scalar height is needed as a
height input. The determinant has separate archimedean and finite tests. -/
theorem witness {ι : Type*} (p : ι → ℕ) (v : ι → ℂ →*₀ ℝ)
    (pos : ∀ i z, 0 ≤ v i z)
    (d : ℕ) (v₀ c₀ g₀ q : ℂ) (vol c g : ι → ℂ)
    (base : v₀*c₀ = g₀^d*q) (tw : ∀ i, vol i*c i = g i^d*q)
    (hc : c₀ ≠ 0) (hg : ∀ i, g i ≠ 0) (hv : ∀ i, vol i ≠ 0)
    (a b s : ℝ) (e : ℕ → ℝ)
    (arch : ∀ σ : ℂ ≃+* ℂ, ‖σ c₀‖ ≤ exp a)
    (finite : ∀ i, v i (c i) ≤ exp (e (p i)))
    (cost : ∀ᶠ N in atTop, ∑ l ∈ range N with l.Prime, e l ≤ b)
    (sc : Height p v s (fun i => g₀/g i)) :
    Height p v (a+b+d*s) (fun i => v₀/vol i) := by
  obtain ⟨H, α, f, hn, hA, hF, hS⟩ := sc
  refine ⟨c₀*H^d, a+d*α, fun l => e l + d*f l, mul_ne_zero hc (pow_ne_zero _ hn), ?_, ?_, ?_⟩
  · intro σ
    rw [map_mul, map_pow, norm_mul, norm_pow, exp_add, exp_nat_mul]
    exact mul_le_mul (arch σ) (pow_le_pow_left₀ (norm_nonneg _) (hA σ) d)
      (by positivity) (exp_pos _).le
  · intro i
    have id : c₀ * H^d * (v₀/vol i) = c i * (H * (g₀/g i))^d := by
      rw [ratio d base (tw i) hc (hg i) (hv i), mul_pow]
      field_simp
    rw [id, map_mul, map_pow, exp_add, exp_nat_mul]
    exact mul_le_mul (finite i) (pow_le_pow_left₀ (pos i _) (hF i) d)
      (pow_nonneg (pos i _) d) (exp_pos _).le
  · filter_upwards [cost, hS] with N h₁ h₂
    rw [sum_add_distrib, ← mul_sum]
    linarith only [h₁, mul_le_mul_of_nonneg_left h₂ (Nat.cast_nonneg (α := ℝ) d)]

/-- The one-lift height bound in fixed coordinates. The base is untwisted,
sel chooses the twist at each embedding and d is the complex row dimension. -/
theorem joint_height {ι τ : Type*} (p : ι → ℕ) (v : ι → ℂ →*₀ ℝ)
    (pos : ∀ i z, 0 ≤ v i z)
    (base : τ) (sel : ι → τ) (h : ℂ) (B : τ → Matrix n n ℂ) (A : Matrix n t ℂ)
    (γ : τ → ℂ) (W : Matrix t n ℂ) (F : Matrix n t ℂ)
    (hb : ∀ i, IsUnit (B i).det) (hg : ∀ i, γ i ≠ 0)
    (rangeId : ∀ i, W * (F * (γ i • A).conjTranspose) = (γ i • A).conjTranspose)
    (basis : ∀ i, (F * (γ i • A).conjTranspose).det ≠ 0)
    (a b s : ℝ) (e : ℕ → ℝ) :
    let C := fun i => (F * transfer h (B i) (γ i • A) * W).det
    let g := fun i => γ i * star (γ i)
    C base ≠ 0 →
    (∀ σ : ℂ ≃+* ℂ, ‖σ (C base)‖ ≤ exp a) →
    (∀ i, v i (C (sel i)) ≤ exp (e (p i))) →
    (∀ᶠ N in atTop, ∑ l ∈ range N with l.Prime, e l ≤ b) →
    Height p v s (fun i => g base / g (sel i)) →
    Height p v (a+b+Fintype.card n*s) (fun i => (B base).det / (B (sel i)).det) := by
  intro C g h0 arch fin cost hs
  have eq (i : τ) : (B i).det * C i =
      g i ^ Fintype.card n * (h • (A * A.conjTranspose)).det := by
    dsimp only [C, g]
    rw [fixed_det _ _ _ W F (rangeId i) (basis i)]
    exact factor h _ _ A (hb i)
  exact witness p v pos _ _ _ _ _ (fun i => (B (sel i)).det) (fun i => C (sel i)) (fun i => g (sel i))
    (eq base) (fun i => eq (sel i)) h0
    (fun i => mul_ne_zero (hg (sel i)) (by simpa using hg (sel i))) (fun i => (hb (sel i)).ne_zero) a b s e arch fin cost hs

/-- A family with local magnitudes equal to a rational reciprocal has
a matching lower bound by multiplying with its cancelling family. -/
theorem lower {ι : Type*} (H : ℝ → (ι → ℂ) → Prop)
    (mul : ∀ {a b y z}, H a y → H b z → H (a+b) (y*z))
    (nonneg : ∀ {a}, H a 1 → 0 ≤ a)
    {y z : ι → ℂ} {a b : ℝ} (hy : H a y) (hz : H (-b) z) (inv : y*z=1) :
    b ≤ a := by
  have h := mul hy hz
  rw [inv] at h
  linarith only [nonneg h]

/-- Sharp height of a family whose product with K is a local unit
everywhere, using the product formula only on the constant family 1. -/
theorem sharp {ι : Type*} (p : ι → ℕ) (v : ι → ℂ →*₀ ℝ)
    (nonneg : ∀ {a}, Height p v a 1 → 0 ≤ a)
    (K : ℂ) (y : ι → ℂ) (b : ℝ) (hk : K ≠ 0)
    (arch : ∀ σ : ℂ ≃+* ℂ, ‖σ K‖ = exp b)
    (unit : ∀ i, v i (K * y i) = 1) :
    Height p v b y ∧ ∀ c, Height p v c y → b ≤ c := by
  constructor
  · exact ⟨K, b, fun _ => 0, hk, fun σ => (arch σ).le, fun i => by simp [unit], by simp⟩
  · rintro c ⟨H, α, f, hn, hA, hF, hS⟩
    have h : Height p v (c-b) 1 := by
      refine ⟨H/K, α-b, f, div_ne_zero hn hk, ?_, ?_, ?_⟩
      · intro σ
        rw [map_div₀, norm_div, arch, exp_sub]
        exact div_le_div_of_nonneg_right (hA σ) (exp_pos _).le
      · intro i
        simp only [Pi.one_apply, mul_one]
        have he := congrArg (v i) (show H/K * (K*y i) = H*y i by field_simp)
        rw [map_mul, unit, mul_one] at he
        rw [he]
        exact hF i
      · filter_upwards [hS] with N hN
        linarith only [hN]
    exact sub_nonneg.mp (nonneg h)

#print axioms sharp
#print axioms witness
#print axioms lower
#print axioms fixed_det
#print axioms joint_height
#print axioms J_sq
#print axioms J_anti
#print axioms intertwine
#print axioms swap
#print axioms factor
#print axioms ratio

end
end RelativeTheta
