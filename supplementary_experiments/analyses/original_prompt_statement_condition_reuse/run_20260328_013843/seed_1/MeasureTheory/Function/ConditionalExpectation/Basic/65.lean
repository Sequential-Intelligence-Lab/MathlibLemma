import Mathlib

open scoped MeasureTheory

lemma condExp_invariance_under_translation
    {α : Type _} [MeasurableSpace α]
    (m : MeasurableSpace α) (μ : Measure α)
    (f : α → ℝ) (c : ℝ)
    [SigmaFinite ((Measure.trim (by infer_instance : MeasurableSpace α ≤ m) μ))] :
    μ[fun x ↦ f x + c | m] =ᵐ[μ] μ[f | m] + μ[fun _ : α ↦ c | m] := by
  sorry