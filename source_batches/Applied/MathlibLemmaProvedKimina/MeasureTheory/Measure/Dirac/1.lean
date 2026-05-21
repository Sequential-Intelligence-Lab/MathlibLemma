import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_apply_inter_left_of_mem {a : α} {s t : Set α}
    (hs : MeasurableSet s) (ht : MeasurableSet t) (ha : a ∈ s) :
    Measure.dirac a (s ∩ t) = Measure.dirac a t := by
  by_cases h : a ∈ t
  · -- Case where a ∈ t
    have h4 : a ∈ s ∩ t := by
      exact ⟨ha, h⟩
    simp_all [Measure.dirac_apply, h4, h]
  · -- Case where a ∉ t
    have h5 : a ∉ s ∩ t := by
      intro h6
      have h7 : a ∈ t := by
        have h8 : a ∈ s ∩ t := h6
        exact h8.2
      tauto
    simp_all [Measure.dirac_apply, h5, h]