import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_apply_preimage {a : β} {f : α → β} {s : Set β}
    (hf : Measurable f) (hs : MeasurableSet s) :
    Measure.dirac a s = (Measure.dirac a) (f ⁻¹' f ⁻¹' s) := by
  sorry
