import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma ne_of_lt_of_le [Preorder α] {a b c : α} (h₁ : a < b) (h₂ : b ≤ c) (h₃ : c ≤ a) : b ≠ c := by
  have h_no_b_le_a : ¬(b ≤ a) := by
    have h₄ : ¬(b ≤ a) := by
      -- Use the property of `<` in a preorder to get `¬(b ≤ a)`
      have h₅ : a < b := h₁
      have h₆ : ¬(b ≤ a) := by
        -- Use the lemma `lt_iff_le_not_le` to decompose `a < b`
        have h₇ : a ≤ b ∧ ¬(b ≤ a) := by
          exact lt_iff_le_not_le.mp h₅
        -- Extract the second part of the conjunction
        exact h₇.2
      exact h₆
    exact h₄
  
  have h_b_le_a : b ≤ a := by
    -- Use the transitivity of the ≤ relation to combine b ≤ c and c ≤ a
    have h₄ : b ≤ a := by
      calc
        b ≤ c := h₂
        _ ≤ a := h₃
    -- The result is exactly what we need
    exact h₄
  
  have h_false : False := by
    -- Apply the contradiction: h_no_b_le_a (¬(b ≤ a)) to h_b_le_a (b ≤ a)
    have h₄ : ¬(b ≤ a) := h_no_b_le_a
    have h₅ : b ≤ a := h_b_le_a
    exact h₄ h₅
  
  have h_b_ne_c : b ≠ c := by
    -- Since we have a contradiction, we can derive anything, including b ≠ c
    exfalso
    exact h_false
  
  exact h_b_ne_c