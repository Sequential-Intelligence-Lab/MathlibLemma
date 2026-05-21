import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_subsingleton_unique
    [Subsingleton α] (μ : Measure α) :
    μ = Measure.dirac (Classical.choice inferInstance) := by
  sorry
