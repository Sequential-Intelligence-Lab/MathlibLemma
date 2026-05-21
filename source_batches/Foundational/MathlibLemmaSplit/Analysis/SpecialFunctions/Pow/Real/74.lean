import Mathlib

lemma Real.rpow_ae_measurable {α : Type*} [MeasurableSpace α] (f g : α → ℝ) :
    AEMeasurable (fun x => f x ^ g x) := by
  sorry
