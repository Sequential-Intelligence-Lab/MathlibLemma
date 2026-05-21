import Mathlib

lemma intervalIntegrable_sum {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {ι} (f : ι → ℝ → ℝ)
    (hf : ∀ i, IntervalIntegrable (f i) μ a b) :
    IntervalIntegrable (fun x => ∑ i, f i x) μ a b := by
  sorry
