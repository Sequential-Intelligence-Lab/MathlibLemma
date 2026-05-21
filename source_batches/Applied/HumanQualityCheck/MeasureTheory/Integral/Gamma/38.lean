import Mathlib

/-- The derivative in `b` of the integral `∫ x>0, x^q * exp(-b x^p)`. -/
lemma Real.hasDerivAt_integral_rpow_mul_exp_neg_mul_rpow_in_b
    {p q b : ℝ} (hp : 0 < p) (hq : -1 < q) (hb : 0 < b) :
    HasDerivAt
      (fun b : ℝ => ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-b * x ^ p))
      (-(1 / p) * (q + 1) / p * b ^ (-((q + 1) / p) - 1) * Real.Gamma ((q + 1) / p))
      b := by
  let s := (q + 1) / p
  have integral_eq : ∀ {y : ℝ}, 0 < y →
      (∫ x in Set.Ioi 0, x ^ q * exp (-y * x ^ p)) =
      (1 / p) * Gamma s * y ^ (-s) := by
    intro y hy
    dsimp [s]
    rw [integral_rpow_mul_exp_neg_mul_rpow hp hq hy]
    rw [rpow_neg (le_of_lt hy)]
    field_simp [hy.ne']
    rw [mul_comm (y ^ _) (Gamma _), mul_assoc, ← Real.rpow_add hy]
    ring_nf
    rw [rpow_zero, mul_one]
  apply HasDerivAt.congr_of_eventuallyEq (f := fun y => (1 / p) * Gamma s * y ^ (-s))
  · rw [mul_assoc]
    apply HasDerivAt.congr_deriv (f' := ((1 / p) * Gamma s) * (1 * -s * b ^ (-s - 1)))
    · apply HasDerivAt.const_mul
      simp only [one_mul]
      nth_rewrite 2 [← one_mul (-s)]
      apply HasDerivAt.rpow_const (hasDerivAt_id b) (p := -s)
      left
      exact hb.ne'
    · dsimp [s]
      ring
  · filter_upwards [Ioi_mem_nhds hb] with y hy
    exact integral_eq hy
