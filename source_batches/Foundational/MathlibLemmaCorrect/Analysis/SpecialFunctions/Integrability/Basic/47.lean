import Mathlib

lemma intervalIntegrable_sin_mul_cos {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => Real.sin x * Real.cos x) μ a b := by
  sorry
