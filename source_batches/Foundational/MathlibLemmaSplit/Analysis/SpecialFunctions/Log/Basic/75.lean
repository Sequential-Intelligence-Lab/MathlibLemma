import Mathlib

lemma Real.aestronglyMeasurable_log {α} [MeasureTheory.MeasurableSpace α]
    {f : α → ℝ} (hf : MeasureTheory.AEStronglyMeasurable f μ)
    (h₀ : ∀ᵐ x ∂μ, f x ≠ 0) :
    MeasureTheory.AEStronglyMeasurable (fun x => Real.log (f x)) μ := by
  sorry
