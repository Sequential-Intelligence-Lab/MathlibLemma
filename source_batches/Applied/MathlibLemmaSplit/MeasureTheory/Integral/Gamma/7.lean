import Mathlib

/-- Differentiability in `q` of the parametric integral defining a generalized Gamma integral. -/
lemma Real.differentiable_param_integral_rpow_mul_exp
    {p : ℝ} (hp : 0 < p) :
    Differentiable ℝ (fun q : ℝ =>
      ∫ x in Set.Ioi (0 : ℝ), x ^ q * Real.exp (-(x ^ p))) := by
  sorry
