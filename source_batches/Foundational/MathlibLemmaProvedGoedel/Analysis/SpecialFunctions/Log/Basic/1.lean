import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_natCast_succ (n : ℕ) :
    Real.log (Nat.succ n) = Real.log (n + 1) := by
  have h_cast : (Nat.succ n : ℝ) = (n + 1 : ℝ) := by
    norm_cast
    <;> simp [Nat.cast_add, Nat.cast_one]
    <;> ring_nf
    <;> norm_num
    <;> simp_all [Nat.cast_add, Nat.cast_one]
    <;> linarith
  
  have h_main : Real.log (Nat.succ n) = Real.log (n + 1) := by
    have h₁ : (Nat.succ n : ℝ) = (n + 1 : ℝ) := h_cast
    have h₂ : Real.log (Nat.succ n) = Real.log ((n + 1 : ℝ)) := by
      -- Use the fact that the casts are equal to substitute inside the logarithm
      have h₃ : (Nat.succ n : ℝ) = (n + 1 : ℝ) := h_cast
      -- Use the property of logarithms to equate the logs of equal arguments
      calc
        Real.log (Nat.succ n) = Real.log ((Nat.succ n : ℝ)) := by norm_cast
        _ = Real.log ((n + 1 : ℝ)) := by rw [h₃]
        _ = Real.log ((n + 1 : ℝ)) := by rfl
    -- Simplify the right-hand side to match the goal
    have h₃ : Real.log ((n + 1 : ℝ)) = Real.log (n + 1) := by norm_num
    -- Combine the results to get the final equality
    calc
      Real.log (Nat.succ n) = Real.log ((n + 1 : ℝ)) := h₂
      _ = Real.log (n + 1) := by norm_num
  
  apply h_main