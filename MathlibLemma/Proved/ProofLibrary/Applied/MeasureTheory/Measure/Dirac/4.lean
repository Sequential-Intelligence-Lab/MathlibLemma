import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_apply_union_of_mem_right {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ t) :
    Measure.dirac a (s ∪ t) = 1 := by
  classical
  have hmem : a ∈ s ∪ t := Or.inr ha
  -- Use the standard formula for the Dirac measure on a measurable set,
  -- then simplify the `if` using `hmem`.
  simpa [Measure.dirac_apply, hs.union ht, hmem]
