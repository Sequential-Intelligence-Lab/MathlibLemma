import Mathlib

lemma intervalIntegrable_cos_mul_rpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} :
    IntervalIntegrable (fun x => Real.cos x * x ^ r) μ a b := by
  sorry
