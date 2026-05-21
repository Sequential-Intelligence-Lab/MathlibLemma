import Mathlib

lemma intervalIntegrable_id_cubed {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} :
    IntervalIntegrable (fun x => x^3) μ a b := by
  sorry
