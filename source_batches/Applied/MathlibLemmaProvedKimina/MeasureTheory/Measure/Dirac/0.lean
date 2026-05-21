import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_apply_inter_of_mem {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ s ∩ t) :
    Measure.dirac a (s ∩ t) = 1 := by
  have h3 : a ∈ s ∩ t := ha
  have h4 : Measure.dirac a (s ∩ t) = 1 := by
    have h5 : a ∈ s ∩ t := h3
    simp [Measure.dirac_apply, h5, MeasurableSet.inter hs ht]
  exact h4