import Mathlib

lemma gronwallBound_bound_by_exp_with_shift
    {δ K ε x : ℝ} :
    ∃ C, ∀ x, |gronwallBound δ K ε x| ≤ C * exp (|K| * |x|) := by
  sorry
