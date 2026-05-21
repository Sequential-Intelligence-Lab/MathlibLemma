import Mathlib

lemma intervalIntegrable_id_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => x^2) μ a b := by
  sorry
