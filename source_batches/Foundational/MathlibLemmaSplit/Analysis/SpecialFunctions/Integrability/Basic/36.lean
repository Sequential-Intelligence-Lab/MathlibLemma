import Mathlib

lemma intervalIntegrable_log_comp {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {f : ℝ → ℝ}
    (hf : ContinuousOn f [[a, b]]) (h0 : ∀ x ∈ [[a, b]], 0 < f x) :
    IntervalIntegrable (fun x => Real.log (f x)) μ a b := by
  sorry
