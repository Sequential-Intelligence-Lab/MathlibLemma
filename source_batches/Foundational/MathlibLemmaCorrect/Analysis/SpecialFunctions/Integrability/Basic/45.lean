import Mathlib

lemma intervalIntegrable_sin_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => Real.sin x ^ 2) μ a b := by
  sorry
