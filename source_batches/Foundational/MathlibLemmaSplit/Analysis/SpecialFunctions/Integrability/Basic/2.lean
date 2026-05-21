import Mathlib

lemma intervalIntegrable_pow_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (n : ℕ) :
    IntervalIntegrable (fun x : ℝ => |x| ^ n) μ a b := by
  sorry
