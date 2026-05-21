import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma disjSum_card_le {α β} (s : Finset α) (t : Finset β) :
    (s.disjSum t).card ≤ s.card + t.card := by
  -- Use the fact that the cardinality of the disjoint sum is the sum of the cardinalities of the individual sets minus the cardinality of their intersection.
  rw [Finset.card_disjSum]
  -- Apply the lemma that the cardinality of the disjoint sum is less than or equal to the sum of the cardinalities of the individual sets.
  <;> apply Nat.le_add_right
  -- Simplify the expression to confirm the inequality.
  <;> simp