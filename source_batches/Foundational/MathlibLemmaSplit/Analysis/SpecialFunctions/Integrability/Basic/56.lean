import Mathlib

lemma intervalIntegrable_polynomial {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} (p : Polynomial) :
    IntervalIntegrable (fun x => p.eval x) μ a b := by
  sorry
