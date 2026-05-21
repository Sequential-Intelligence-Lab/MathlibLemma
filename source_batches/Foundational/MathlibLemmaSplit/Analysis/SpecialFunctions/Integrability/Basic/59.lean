import Mathlib

lemma intervalIntegrable_prod {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b : ℝ} {ι} (s : Finset ι) (f : ι → ℝ → ℝ)
    (hf : ∀ i ∈ s, IntervalIntegrable (f i) μ a b)
    (hbounded : ∀ i ∈ s, ∀ᵐ x ∂μ.restrict (Ioc a b), |f i x| ≤ 1) :
    IntervalIntegrable (fun x => ∏ i in s, f i x) μ a b := by
  sorry
