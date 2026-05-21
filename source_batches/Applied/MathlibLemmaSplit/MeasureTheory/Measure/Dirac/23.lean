import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_ae_eq_of_ne {a b : α} (h : a ≠ b) :
    (Filter.ae (Measure.dirac a)) ≤ Filter.pure b := by
  sorry
