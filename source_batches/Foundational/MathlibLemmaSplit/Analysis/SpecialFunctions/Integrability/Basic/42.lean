import Mathlib

lemma intervalIntegrable_one_div_add_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x => (1 : ℝ) / (c + x^2)) μ a b := by
  sorry
