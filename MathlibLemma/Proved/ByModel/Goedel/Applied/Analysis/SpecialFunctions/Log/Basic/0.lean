import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_add_one_le_log_succ (n : ℕ) :
    Real.log (n + 1) ≤ Real.log (n.succ) := by
  have h_main : (n + 1 : ℝ) = (n.succ : ℝ) := by
    norm_cast
    <;> simp [Nat.cast_add, Nat.cast_one, Nat.succ_eq_add_one]
    <;> ring_nf
    <;> norm_num
    <;> simp_all [Nat.cast_add, Nat.cast_one, Nat.succ_eq_add_one]
    <;> linarith
  
  have h_log_eq : Real.log (n + 1) = Real.log (n.succ) := by
    rw [show (n + 1 : ℝ) = (n.succ : ℝ) by exact h_main]
    <;> simp [Real.log_injEq]
    <;> norm_num
    <;> linarith
  
  have h_final : Real.log (n + 1) ≤ Real.log (n.succ) := by
    rw [h_log_eq]
    <;>
    linarith
  
  exact h_final