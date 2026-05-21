import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma le_of_ne_of_lt [PartialOrder α] {a b : α} (h₁ : a ≠ b) (h₂ : a < b) : a ≤ b := by
  -- Use the definition of strict order to get a ≤ b from a < b
  have h₃ : a ≤ b := h₂.le
  -- Since a ≠ b, the strict order a < b implies a ≤ b
  exact h₃