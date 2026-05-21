import Mathlib

lemma intervalIntegrable_finset_sum {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {ι} (s : Finset ι) (f : ι → ℝ → ℝ)
    (hf : ∀ i ∈ s, IntervalIntegrable (f i) μ a b) :
    IntervalIntegrable (fun x => ∑ i in s, f i x) μ a b := by
  sorry
