import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Fin.eq_of_le_of_not_lt {n : ℕ} {i j : Fin n} (h₁ : i ≤ j) (h₂ : ¬ i < j) : i = j := by
  have h_val_le : i.val ≤ j.val := by
    -- Extract the underlying natural number inequality from the Fin n inequality
    have h : i.val ≤ j.val := by
      -- Use the fact that the order on Fin n is the same as the order on their values
      exact Fin.le_iff_val_le_val.mp h₁
    exact h
  
  have h_not_val_lt : ¬(i.val < j.val) := by
    intro h_val_lt
    -- If i.val < j.val, then i < j in Fin n, which contradicts h₂
    have h_fin_lt : i < j := by
      -- Convert the natural number inequality back to Fin n inequality
      exact Fin.lt_iff_val_lt_val.mpr h_val_lt
    -- Contradiction arises as h₂ states that i is not less than j
    exact h₂ h_fin_lt
  
  have h_val_eq : i.val = j.val := by
    by_contra h_ne
    -- If i.val ≠ j.val, then since i.val ≤ j.val, it must be that i.val < j.val
    have h_lt : i.val < j.val := by
      -- Use the fact that i.val ≤ j.val and i.val ≠ j.val to derive i.val < j.val
      have h_le : i.val ≤ j.val := h_val_le
      have h_ne' : i.val ≠ j.val := h_ne
      -- Use the omega tactic to solve the inequality
      omega
    -- This contradicts h_not_val_lt
    exact h_not_val_lt h_lt
  
  have h_main : i = j := by
    -- Use the fact that the values are equal to show that the Fin elements are equal
    apply Fin.ext
    -- Simplify the goal using the equality of the values
    <;> simp_all [Fin.val_eq_val]
    <;> aesop
  
  apply h_main