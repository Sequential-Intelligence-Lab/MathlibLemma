import Mathlib

lemma intervalIntegrable_exp_mul_sin {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => Real.exp x * Real.sin x) μ a b := by
  sorry
