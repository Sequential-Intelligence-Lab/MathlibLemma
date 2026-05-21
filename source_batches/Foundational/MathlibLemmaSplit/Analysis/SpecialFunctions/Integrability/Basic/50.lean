import Mathlib

lemma intervalIntegrable_sin_mul_rpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} :
    IntervalIntegrable (fun x => Real.sin x * x ^ r) μ a b := by
  sorry
