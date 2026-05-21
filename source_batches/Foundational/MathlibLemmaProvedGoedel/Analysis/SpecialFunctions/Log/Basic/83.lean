import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_npow (x : ℝ) (n : ℕ) :
    Real.log (Nat.iterate (fun y => y * x) n 1) =
      Real.log (x ^ n) := by
  have h_main : (Nat.iterate (fun y : ℝ => y * x) n 1 : ℝ) = x ^ n := by
    have h : ∀ n : ℕ, (Nat.iterate (fun y : ℝ => y * x) n 1 : ℝ) = x ^ n := by
      intro n
      induction n with
      | zero =>
        norm_num
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        rw [ih]
        simp [pow_succ, mul_assoc]
        <;> ring_nf
        <;> simp_all [mul_assoc]
        <;> field_simp
        <;> ring_nf
    exact h n
  
  have h_final : Real.log (Nat.iterate (fun y => y * x) n 1) = Real.log (x ^ n) := by
    rw [h_main]
    <;>
    simp_all [Real.log_pow]
    <;>
    ring_nf
    <;>
    norm_num
    <;>
    linarith
  
  apply h_final