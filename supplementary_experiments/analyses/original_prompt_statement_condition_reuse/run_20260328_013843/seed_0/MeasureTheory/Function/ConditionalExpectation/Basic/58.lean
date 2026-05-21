import Mathlib

open MeasureTheory

lemma condExp_abs_le_essSup {α} {m : MeasurableSpace α} {μ : Measure α}
    (f : α → ℝ) :
    ∀ᵐ x ∂μ, |condexp m μ f x| ≤ essSup (fun x ↦ |f x|) := by
  sorry