import Mathlib.NumberTheory.Harmonic.Bounds
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Finset Real
namespace ThetaIndex
set_option maxHeartbeats 800000

/-- An orbit contributes equally many top places on both sides of
its conjugate pair. The covering counts all tops once. -/
theorem pair_totals {ι : Type*} (S : Finset ι) (left right : ι → ℝ)
    (m T a : ℝ) (cover : ∑ i ∈ S, (left i + right i) = T)
    (balance : ∀ i ∈ S, left i = right i)
    (size : ∀ i ∈ S, m ≤ left i + right i) :
    m*S.card ≤ T ∧ ∑ i ∈ S, a * left i = a*T/2 := by
  constructor
  · rw [← cover, mul_comm, ← nsmul_eq_mul, ← sum_const]
    exact sum_le_sum size
  · rw [sum_add_distrib, ← sum_congr rfl balance] at cover
    rw [← mul_sum, ← cover]
    ring

/-- Sum of the unrounded marked-operator allowances, per column.
The two counting hypotheses encode the alternating orbits of the full mark. -/
theorem marked {ι : Type*} (S : Finset ι) (A : ι → ℝ)
    {p a T m f x Y L : ℝ}
    (hp : 0 < p) (hpY : p ≤ Y) (ha : 0 ≤ a) (hm : 0 < m)
    (hf : 0 ≤ f) (hx : 0 < x)
    (count : m * S.card ≤ T) (weight : ∑ i ∈ S, A i = a*T/2)
    (scale : 2*m*f*a + Y*(1+x^54) ≤ a*L*x^14) :
    let j : ℝ := ↑⌈2*m*f*a/p⌉₊
    m * ∑ i ∈ S, (128*A i*(L/(m*p)) + j/x^14 + x^40) ≤ 65*a*T*L/p := by
  intro j
  have ht : 0 ≤ T := le_trans (by positivity) count
  have hj : j ≤ 2*m*f*a/p + 1 := (Nat.ceil_lt_add_one (by positivity)).le
  have he : j/x^14 + x^40 ≤ a*L/p := by
    have h := (add_le_add_right (mul_le_mul_of_nonneg_right hpY
      (show 0 ≤ 1+x^54 by positivity)) (2*m*f*a))
    have h' : 2*m*f*a + p*(1+x^54) ≤ a*L*x^14 := by linarith
    calc
      _ ≤ (2*m*f*a/p+1)/x^14 + x^40 := by gcongr
      _ ≤ _ := by
        apply (le_div_iff₀ hp).mpr
        apply le_of_mul_le_mul_right _ (pow_pos hx 14)
        calc
          _ = 2*m*f*a + p*(1+x^54) := by field_simp; ring
          _ ≤ _ := h'
  have hj0 : 0 ≤ j := Nat.cast_nonneg _
  simp only [sum_add_distrib, ← sum_mul, ← mul_sum, weight, sum_const, nsmul_eq_mul]
  calc
    _ = 64*a*T*L/p + m * S.card * (j/x^14+x^40) := by field_simp; ring
    _ ≤ 64*a*T*L/p + T * (a*L/p) := by
      exact add_le_add le_rfl (mul_le_mul count he (by positivity) ht)
    _ = _ := by ring

theorem harmonicWeight (Y : ℝ) (hy : 1 ≤ Y) (S : Finset ℕ)
    (hs : S ⊆ Icc 1 ⌊Y⌋₊) :
    ∑ p ∈ S, log p / (p : ℝ) ≤ log Y * (1 + log Y) := by
  have h := harmonic_floor_le_one_add_log Y hy
  simp only [harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast] at h
  calc
    _ ≤ ∑ p ∈ S, log Y * (p : ℝ)⁻¹ := by
      refine sum_le_sum fun p hp => ?_
      obtain ⟨lo,hi⟩ := mem_Icc.mp (hs hp)
      rw [div_eq_mul_inv]
      exact mul_le_mul_of_nonneg_right (Real.log_le_log (by exact_mod_cast (show 0 < p by omega))
        ((Nat.cast_le.mpr hi).trans (Nat.floor_le (by linarith)))) (by positivity)
    _ ≤ _ := by
      rw [← mul_sum]
      exact mul_le_mul_of_nonneg_left ((sum_le_sum_of_subset_of_nonneg hs
        (fun i _ _ => by positivity)).trans h) (Real.log_nonneg hy)

/-- Numerical inputs to the index branch. L = log b, Y = x₁, T = #tops.
The quantity u can be taken to be L^(1/6), even after moving Y in its window. -/
structure Scales where
  m : ℝ
  a : ℝ
  x : ℝ
  b : ℝ
  f : ℝ
  T : ℝ
  D : ℝ
  Y : ℝ
  L : ℝ
  u : ℝ
  N : ℝ
  copies : ℝ
  hm : 0 < m
  ha : 0 < a
  hx : 0 < x
  hb : 1 ≤ b
  hf : 0 < f
  ht : 0 ≤ T
  htf : T ≤ f
  hd : 0 < D
  hy : 1 ≤ Y
  hu : 1 ≤ u
  hL : L = u^6
  hlog : log b = L
  hY : log Y ≤ u
  hl : log N ≤ 30*m*L
  hmx : m^2 ≤ 4*x
  hax : x*b ≤ a
  hc : 0 ≤ copies
  hcopies : copies ≤ 5*D*log (1+b^2)
  slack : 2*m*f*a + Y*(1+x^54) ≤ a*L*x^14

namespace Scales
variable (d : Scales)

noncomputable def raw {ι : Type*} (S : Finset ι) (A : ι → ℝ) (p : ℕ) : ℝ :=
  d.m * ∑ i ∈ S, (128*A i*(d.L/(d.m*p)) +
    (↑⌈2*d.m*d.f*d.a/p⌉₊ : ℝ)/d.x^14 + d.x^40)

/-- Uniform across embeddings. No fixed choice of mark is needed. -/
noncomputable def served (p : ℕ) := 65*d.a*d.T*d.L/p

noncomputable def charge (P : Finset ℕ) :=
  d.copies * ((∑ p ∈ P, d.served p * log p) + 4*d.m*d.f*d.b*log d.N)

theorem index_bound (P : Finset ℕ) (hs : P ⊆ Icc 1 ⌊d.Y⌋₊) :
    d.charge P ≤ 9150*d.D*d.f*d.a*d.L^2*d.u^2 := by
  have hm := d.hm
  have hf := d.hf
  have ha := d.ha
  have ht := d.ht
  have hd := d.hd
  have hu := d.hu
  have hu0 : 0 < d.u := by linarith
  have hb : 0 < d.b := by linarith [d.hb]
  have hl : 1 ≤ d.L := by rw [d.hL]; exact one_le_pow₀ hu
  have hl' : 0 < d.L := by linarith
  have hlog := Real.log_nonneg d.hy
  have hsum : (∑ p ∈ P, d.served p * log p) ≤
      130*d.a*d.f*d.L*d.u^2 := by
    calc
      _ ≤ ∑ p ∈ P, 65*d.a*d.T*d.L * (log p / (p : ℝ)) := by
        refine sum_le_sum fun p hp => ?_
        unfold served
        exact le_of_eq (by ring)
      _ ≤ 65*d.a*d.f*d.L * (d.u * (2*d.u)) := by
        rw [← mul_sum]
        have h4 := (harmonicWeight d.Y d.hy P hs).trans
          (mul_le_mul d.hY (show 1+log d.Y ≤ 2*d.u by linarith [d.hY]) (by linarith) (by linarith))
        have ht' := d.htf
        exact mul_le_mul_of_nonneg_right (by gcongr : 65*d.a*d.T*d.L ≤ 65*d.a*d.f*d.L)
          (show 0 ≤ d.u*(2*d.u) by positivity) |>.trans' (mul_le_mul_of_nonneg_left h4 (by positivity))
      _ = _ := by ring
  have level : 4*d.m*d.f*d.b*log d.N ≤ 480*d.a*d.f*d.L*d.u^2 := by
    have bound : d.m^2*d.b ≤ 4*d.a := by
      linarith [mul_le_mul_of_nonneg_right d.hmx hb.le, d.hax]
    calc
      _ ≤ 4*d.m*d.f*d.b*(30*d.m*d.L) := mul_le_mul_of_nonneg_left d.hl (by positivity)
      _ = 120*d.f*d.L*(d.m^2*d.b) := by ring
      _ ≤ 120*d.f*d.L*(4*d.a) := mul_le_mul_of_nonneg_left bound (by positivity)
      _ = 480*d.a*d.f*d.L := by ring
      _ ≤ _ := le_mul_of_one_le_right (by positivity) (one_le_pow₀ hu)
  have cp : d.copies ≤ 15*d.D*d.L := by
    have one : 1 ≤ d.b^2 := one_le_pow₀ d.hb
    have h := Real.log_le_log (by positivity : 0 < 1+d.b^2)
      (show 1+d.b^2 ≤ 2*d.b^2 by linarith)
    rw [Real.log_mul (by norm_num) (by positivity), Real.log_pow, d.hlog] at h
    have l : log (1+d.b^2) ≤ 3*d.L := by
      norm_num at h
      linarith [Real.log_le_sub_one_of_pos (by norm_num : (0:ℝ) < 2)]
    exact d.hcopies.trans ((mul_le_mul_of_nonneg_left l (by positivity)).trans_eq (by ring))
  unfold charge
  exact (mul_le_mul_of_nonneg_left (add_le_add hsum level) d.hc).trans
    ((mul_le_mul_of_nonneg_right cp (by positivity)).trans_eq (by ring))

/-- Same quantifier order as IndexLe. J p bundles the embedding and allowed
twist. ok p j e says an integral repair matrix exists at log cost at most e. -/
def IndexLe {J : ℕ → Type*} (ok : ∀ p, J p → ℝ → Prop) (δ : ℝ) :=
  ∃ e : ℕ → ℝ, (∀ U : Finset ℕ, ∑ p ∈ U, e p ≤ δ) ∧ ∀ p j, ok p j (e p)

/-- Uniform assembly from local witnesses. Both the finite marked set
and its weights are allowed to depend on j. No global index input. -/
theorem assemble {ι : Type*} {J : ℕ → Type*}
    (ok : ∀ p, J p → ℝ → Prop)
    (mono : ∀ p j e e', e ≤ e' → ok p j e → ok p j e')
    (P : Finset ℕ) (hs : P ⊆ Icc 1 ⌊d.Y⌋₊)
    (N : ℕ) (hn : (N : ℝ) = d.N) (hn1 : 1 ≤ N) (out : N ∉ P)
    (hmark : ∀ p ∈ P, ∀ j : J p, ∃ (S : Finset ι) (A : ι → ℝ),
      d.m*S.card ≤ d.T ∧ (∑ i ∈ S, A i) = d.a*d.T/2 ∧
      ok p j (d.copies * (d.raw S A p * log p)))
    (level : ∀ j, ok N j (d.copies * (4*d.m*d.f*d.b*log d.N)))
    (other : ∀ p ∉ P, p ≠ N → ∀ j, ok p j 0) :
    IndexLe ok (9150*d.D*d.f*d.a*(log d.b)^(7/3 : ℝ)) := by
  have hu : 0 ≤ d.u := le_trans zero_le_one d.hu
  have power : (log d.b)^(7/3 : ℝ) = d.u^14 := by
    rw [d.hlog, d.hL, ← Real.rpow_natCast d.u 6, ← Real.rpow_mul hu,
      show (↑(6 : ℕ) : ℝ) * (7/3) = ↑(14 : ℕ) by norm_num, Real.rpow_natCast]
  rw [show 9150*d.D*d.f*d.a*(log d.b)^(7/3 : ℝ) =
      9150*d.D*d.f*d.a*d.L^2*d.u^2 by rw [power, d.hL]; ring]
  let e := fun p : ℕ => d.copies * ((if p ∈ P then d.served p * log p else 0) +
    (if p = N then 4*d.m*d.f*d.b*log d.N else 0))
  have hl : 0 ≤ d.L := by rw [d.hL]; positivity
  have ha := d.ha
  have ht := d.ht
  have hc := d.hc
  have hm := d.hm
  have hf := d.hf
  have hb : 0 < d.b := by linarith [d.hb]
  have hN : 0 ≤ log d.N := log_nonneg (hn ▸ (Nat.one_le_cast.mpr hn1 : 1 ≤ (N : ℝ)))
  refine ⟨e, fun U => le_trans ?_ (d.index_bound P hs), ?_⟩
  · unfold charge
    simp only [e, ← mul_sum, sum_add_distrib, ← sum_filter]
    apply mul_le_mul_of_nonneg_left _ hc
    apply add_le_add
    · refine sum_le_sum_of_subset_of_nonneg (fun i hi => (mem_filter.mp hi).2) ?_
      intro p hp _
      have lp := log_nonneg (Nat.one_le_cast.mpr (mem_Icc.mp (hs hp)).1 : 1 ≤ (p : ℝ))
      unfold served
      positivity
    · have sub : U.filter (fun p => p = N) ⊆ {N} := by simp [Finset.subset_iff]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      calc
        _ ≤ ∑ _i ∈ ({N} : Finset ℕ), log d.N :=
          sum_le_sum_of_subset_of_nonneg sub (fun _ _ _ => hN)
        _ = _ := sum_singleton _ _
  · intro p j
    by_cases hp : p ∈ P
    · have hne : p ≠ N := by rintro rfl; contradiction
      obtain ⟨S,A,card,wt,w⟩ := hmark p hp j
      obtain ⟨l,r⟩ := mem_Icc.mp (hs hp)
      have h1 : 1 ≤ (p : ℝ) := by exact_mod_cast l
      have h2 := (Nat.cast_le.mpr r).trans (Nat.floor_le (show 0 ≤ d.Y by linarith [d.hy]))
      have h3 : d.raw S A p ≤ d.served p :=
        marked _ _ (by linarith) h2 ha.le hm hf.le d.hx card wt d.slack
      simp [e, hp, hne]
      exact mono _ _ _ _ (mul_le_mul_of_nonneg_left
        (mul_le_mul_of_nonneg_right h3 (Real.log_nonneg h1)) hc) w
    by_cases eq : p = N
    · subst p; simpa [e, out] using level j
    · simpa [e, hp, eq] using other p hp eq j

theorem relative_bound (P : Finset ℕ) (hs : P ⊆ Icc 1 ⌊d.Y⌋₊) :
    d.charge P * d.u^4 ≤ 9150 * d.D * (d.f*d.a*d.L^3) := by
  exact (mul_le_mul_of_nonneg_right (d.index_bound P hs) (by positivity :
      0 ≤ d.u ^ 4)).trans_eq (by rw [d.hL]; ring)

#print axioms pair_totals
#print axioms marked
#print axioms index_bound
#print axioms assemble
#print axioms relative_bound
end Scales
end ThetaIndex
