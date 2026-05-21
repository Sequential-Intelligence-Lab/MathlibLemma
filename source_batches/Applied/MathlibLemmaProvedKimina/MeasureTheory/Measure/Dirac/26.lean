import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
theorem Measure.dirac_isFiniteMeasure (a : α) :
    IsFiniteMeasure (Measure.dirac a) := by
  have h1 : (Measure.dirac a) Set.univ = 1 := by
    simp [Measure.dirac_apply]
  constructor
  · -- Show that the measure of the universal set is finite
    rw [h1]
    all_goals norm_num