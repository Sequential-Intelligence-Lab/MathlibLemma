import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_apply_insert_self (a : α) [MeasurableSingletonClass α] :
    Measure.dirac a {a} = 1 := by
  simpa using
    (Measure.dirac_apply_of_mem (a := a) (s := {a}) (by simp))
