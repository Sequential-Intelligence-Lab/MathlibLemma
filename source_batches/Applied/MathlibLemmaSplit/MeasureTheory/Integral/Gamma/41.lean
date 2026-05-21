import Mathlib

/-- A symmetry lemma for integrals involving `|x|^q * exp(-|x|^p)` on `ℝ`. -/
lemma Real.integral_symm_abs_rpow_mul_exp_neg_abs_rpow
    {p q : ℝ} (hp : 0 < p) :
    ∫ x : ℝ, |x| ^ q * Real.exp (-(|x|) ^ p) =
      2 * ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-(x ^ p)) := by
  sorry
