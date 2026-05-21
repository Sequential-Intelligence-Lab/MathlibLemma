import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat



variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
theorem Measure.dirac_apply_diff_of_mem {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ s) (hnot : a ∉ t) :
    Measure.dirac a (s \ t) = 1 := by
  have h1 : a ∈ s \ t := by
    exact ⟨ha, hnot⟩
  simp [Measure.dirac_apply, h1, MeasurableSet.diff hs ht]
