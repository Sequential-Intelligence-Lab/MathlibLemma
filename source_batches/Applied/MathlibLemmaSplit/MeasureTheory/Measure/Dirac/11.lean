import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_apply_subset_singleton_iff {a : α} {s : Set α}
    (hs : MeasurableSet s) :
    s ⊆ {a} ↔ (Measure.dirac a s = 0 ∨ Measure.dirac a s = 1) := by
  sorry
