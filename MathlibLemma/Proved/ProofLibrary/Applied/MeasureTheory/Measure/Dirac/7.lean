import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_apply_mono {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (hst : s ⊆ t) :
    Measure.dirac a s ≤ Measure.dirac a t := by
  -- The measurability assumptions `hs` and `ht` are not needed here.
  simpa using (measure_mono (μ := Measure.dirac a) hst)
