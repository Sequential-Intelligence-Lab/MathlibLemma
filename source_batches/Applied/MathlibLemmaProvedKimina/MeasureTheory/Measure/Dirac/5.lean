import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_apply_inter_compl {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ s) (hnot : a ∉ t) :
    Measure.dirac a (s ∩ tᶜ) = 1 := by 
  have h1 : a ∈ s ∩ tᶜ := by
    constructor
    · exact ha
    · simpa using hnot
  have h2 : MeasurableSet (s ∩ tᶜ) := by
    apply MeasurableSet.inter
    exact hs
    apply MeasurableSet.compl
    exact ht
  simp [Measure.dirac_apply, h1, h2]