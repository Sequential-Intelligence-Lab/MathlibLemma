import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Finset.subset_empty_iff {α} {s : Finset α} :
    s ⊆ (∅ : Finset α) ↔ s = ∅ := by
  constructor <;> intro h
  -- (⇒) If s ⊆ ∅, then s = ∅
  -- By definition of a subset, s ⊆ ∅ means every element of s is also an element of ∅.
  -- Since ∅ has no elements, the only set s that can satisfy s ⊆ ∅ is ∅ itself.
  <;> simp_all [Finset.subset_def, not_false_iff]
  -- (⇐) If s = ∅, then s ⊆ ∅
  -- To show s ⊆ ∅, we need to show every element of s is also an element of ∅.
  -- Since s = ∅, there are no elements in s, so the condition is vacuously true.
  <;> aesop