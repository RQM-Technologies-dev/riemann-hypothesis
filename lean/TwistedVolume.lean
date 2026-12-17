import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/- Standalone algebraic part of the twisted-volume comparison. -/
namespace TwistedVolume
open Matrix
variable {n m : Type*} [Fintype n] [Fintype m] [DecidableEq n] [DecidableEq m]

/-- The regularized spectral determinant of the doubled operator.
No full-rank assumption, and no problems from unmatched zero modes. -/
theorem spectral (A : Matrix m n ℂ) (z : ℂ) :
    (fromBlocks 1 (z • A.conjTranspose) (z • A) 1).det =
      (1 - z^2 • (A.conjTranspose * A)).det := by
  rw [det_fromBlocks_one₂₂, Matrix.smul_mul, Matrix.mul_smul, smul_smul, pow_two]

/-- Restrict the identity block to the output only. This directly recovers
the Gram determinant even when there are more outputs than inputs. -/
theorem gram (A : Matrix m n ℂ) :
    (fromBlocks 0 (-A.conjTranspose) A 1).det = (A.conjTranspose * A).det := by
  rw [det_fromBlocks_one₂₂, Matrix.neg_mul, zero_sub, neg_neg]

/-- The same compression works with two different legs, e.g. after
changing the embedding on just the conjugate leg. -/
theorem mixed (A : Matrix m n ℂ) (B : Matrix n m ℂ) :
    (fromBlocks 0 (-B) A 1).det = (B * A).det := by
  rw [det_fromBlocks_one₂₂, Matrix.neg_mul, zero_sub, neg_neg]

/-- A product-formula inequality for the row and inverse-square witnesses
with their *unrounded* costs. H = m k U, B = m k B₀. -/
theorem comparison {V δ D b m t r k B₀ U X : ℝ}
    (h : 0 ≤ 2*(V + 2*δ + D*b) +
      (2*(m*(D*(2*(r*B₀)) + D*(r*B₀) + D*(10*m*X + k*(6*B₀-U)))) +
        D*(m^2*(2*t*X)))) :
    D*(m*k*U - ((3*r+6*k)*m*B₀ + m^2*(10+t)*X + b)) ≤ V + 2*δ := by
  linarith only [h]

/-- Abstract version of the final HeightLe step. The three input
families are the row ratio, product of inverse lift ratios and inverse
squared constant raised to D. Only multiplicativity of upper bounds and
the product formula for 1 are used. -/
theorem paired_comparison {F : Type*} [CommMonoid F]
    (height : ℝ → F → Prop)
    (mul : ∀ {a b y z}, height a y → height b z → height (a+b) (y*z))
    (nonneg : ∀ {a}, height a 1 → 0 ≤ a)
    {V δ D b m t r k B₀ U X : ℝ} {row lifts constants : F}
    (rows : height (V + 2*δ + D*b) row)
    (chain : height (m*(D*(2*(r*B₀)) + D*(r*B₀) + D*(10*m*X + k*(6*B₀-U)))) lifts)
    (cost : height (D*(m^2*(2*t*X))) constants)
    (cancel : row^2 * (lifts^2 * constants) = 1) :
    D*(m*k*U - ((3*r+6*k)*m*B₀ + m^2*(10+t)*X + b)) ≤ V + 2*δ := by
  have h := mul (mul rows rows) (mul (mul chain chain) cost)
  rw [← pow_two, ← pow_two, cancel] at h
  apply comparison
  linarith only [nonneg h]

/-- Combine the sharpened C with the A/B size, index and missing-row
estimates. Here Y is x^99 and X is x^999. -/
theorem central {V δ D b m t r k B₀ U X Y R : ℝ} (hd : 0 < D)
    (upper : V ≤ D*(m*k*U - m*R + 5*(m*k*B₀) + Y) + 4*D*Y)
    (lower : D*(m*k*U - ((3*r+6*k)*m*B₀ + m^2*(10+t)*X + b)) ≤ V + 2*δ) :
    m*R ≤ (3*r+11*k)*m*B₀ + m^2*(10+t)*X + b + 5*Y + 2*δ/D := by
  rw [add_comm _ (2*δ/D), ← sub_le_iff_le_add, le_div_iff₀ hd]
  linarith only [upper, lower]

#print axioms paired_comparison
#print axioms central
#print axioms spectral
#print axioms gram
#print axioms mixed
#print axioms comparison
end TwistedVolume
