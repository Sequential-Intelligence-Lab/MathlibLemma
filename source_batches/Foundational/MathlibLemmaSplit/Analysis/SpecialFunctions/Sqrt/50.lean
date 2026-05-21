import Mathlib

lemma integrable_sqrt_of_nonneg {α} [MeasureTheory.MeasurableSpace α]
    {μ : MeasureTheory.Measure α} {f : α → ℝ}
    (hf : MeasureTheory.Integrable f μ)
    (hnonneg : ∀ᵐ x ∂μ, 0 ≤ f x) :
    MeasureTheory.Integrable (fun x => √(f x)) μ := by
  sorry
