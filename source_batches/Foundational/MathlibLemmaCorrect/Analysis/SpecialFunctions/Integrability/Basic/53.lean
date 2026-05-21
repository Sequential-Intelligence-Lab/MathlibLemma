import Mathlib

lemma intervalIntegrable_exp_mul_cos {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => Real.exp x * Real.cos x) μ a b := by
  sorry
