import Mathlib

lemma intervalIntegrable_const_mul_exp {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b c : ℝ} :
    IntervalIntegrable (fun x : ℝ => c * Real.exp x) μ a b := by
  sorry
