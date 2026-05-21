import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma le_of_ne_of_lt [PartialOrder α] {a b : α} (h₁ : a ≠ b) (h₂ : a < b) : a ≤ b := by
  have h₃ : a ≤ b := by
    have h₄ : a ≤ b ∧ ¬(b ≤ a) := by
      -- Decompose `a < b` into `a ≤ b ∧ ¬(b ≤ a)`
      rw [lt_iff_le_not_le] at h₂
      exact h₂
    -- Extract `a ≤ b` from the conjunction
    exact h₄.1
  exact h₃