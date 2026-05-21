import Mathlib

/-- Non-negativity a.e. of the complex Gamma kernel. -/
lemma Complex.aestronglyMeasurable_norm_rpow_mul_exp_neg_rpow
    {p q : ℝ} :
    AEStronglyMeasurable (fun x : ℂ => ‖x‖ ^ q * Real.exp (-‖x‖ ^ p)) := by
  sorry
