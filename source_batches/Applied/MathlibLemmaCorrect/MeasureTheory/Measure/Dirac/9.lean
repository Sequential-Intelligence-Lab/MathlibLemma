import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_apply_insert_of_ne {a x : α} {s : Set α}
    (hs : MeasurableSet s) (hx : x ≠ a) (ha : a ∈ s) :
    Measure.dirac a (insert x s) = 1 := by
  sorry
