import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_map_injective
    [SeparatesPoints β] {f : α → β} (hf : Measurable f) :
    Function.Injective fun a : α => (Measure.dirac a).map f := by
  sorry
