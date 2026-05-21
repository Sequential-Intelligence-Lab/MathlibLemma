import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_sub_ne_zero {a b : α} (h : a ≠ b) :
    (Measure.dirac a : Measure α)
      - Measure.dirac b ≠ 0 := by
  sorry
