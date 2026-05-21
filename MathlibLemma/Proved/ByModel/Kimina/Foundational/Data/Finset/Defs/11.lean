import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Finset.subset_of_ssubset_or_eq {α} {s t : Finset α}
    (h : s ⊂ t ∨ s = t) : s ⊆ t := by
  rcases h with (h | h)
  · -- Case where s is a strict subset of t
    exact h.1
  · -- Case where s = t
    rw [h]
    all_goals
      simp