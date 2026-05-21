import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_comp_left
    {a : α} {f : α → β} (hf : Measurable f) :
    Measure.dirac a = (Measure.dirac (f a)).map
      (Classical.choice (Classical.decEq β) ∘ f) := by
  sorry
