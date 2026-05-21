import Mathlib

lemma sqrt_integrable_comp {α} [MeasureTheory.MeasurableSpace α]
    {μ : MeasureTheory.Measure α} {f : α → ℝ}
    (hf : MeasureTheory.Integrable f μ)
    (hpos : ∀ᵐ x ∂μ, 0 ≤ f x) :
    MeasureTheory.Integrable (fun x => √(f x)) μ := by
  sorry
