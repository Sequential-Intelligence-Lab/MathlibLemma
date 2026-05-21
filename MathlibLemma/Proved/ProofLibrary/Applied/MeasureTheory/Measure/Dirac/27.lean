import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
theorem dirac_isProbabilityMeasure (a : α) :
    MeasureTheory.IsProbabilityMeasure (Measure.dirac a) := by
  have h : (Measure.dirac a) Set.univ = 1 := by
    simp [Measure.dirac_apply, Set.mem_univ]
  rw [MeasureTheory.isProbabilityMeasure_iff]
  exact h
