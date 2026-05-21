import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_log_base (a x : ℝ) (ha : 0 < a) (ha1 : a ≠ 1) (hx : 0 < x) :
    a ^ (log x / log a) = x := by
  have h_log_a_ne_zero : Real.log a ≠ 0 := by
    have h₁ : a ≠ 1 := ha1
    have h₂ : 0 < a := ha
    have h₃ : Real.log a ≠ 0 := by
      intro h
      have h₄ : Real.log a = 0 := h
      have h₅ : a = 1 := by
        rw [← Real.exp_log h₂, ← Real.exp_log (by norm_num : (1 : ℝ) > 0)]
        simp [h₄]
      contradiction
    exact h₃
  
  have h_simplify_exponent : (log x / log a) * log a = log x := by
    have h₁ : (log x / log a) * log a = log x := by
      field_simp [h_log_a_ne_zero]
      <;> ring
      <;> simp_all [Real.log_mul, Real.log_rpow]
      <;> field_simp [h_log_a_ne_zero]
      <;> linarith
    exact h₁
  
  have h_rpow_def : a ^ (log x / log a) = Real.exp ((log x / log a) * Real.log a) := by
    rw [Real.rpow_def_of_pos ha]
    <;> simp [Real.exp_log]
    <;> field_simp [h_log_a_ne_zero]
    <;> ring_nf
  
  have h_exp_simplify : Real.exp ((log x / log a) * Real.log a) = Real.exp (Real.log x) := by
    rw [h_simplify_exponent]
    <;>
    simp_all [Real.exp_log]
    <;>
    field_simp [h_log_a_ne_zero]
    <;>
    ring_nf
  
  have h_exp_log : Real.exp (Real.log x) = x := by
    rw [Real.exp_log hx]
  
  have h_final : a ^ (log x / log a) = x := by
    calc
      a ^ (log x / log a) = Real.exp ((log x / log a) * Real.log a) := by rw [h_rpow_def]
      _ = Real.exp (Real.log x) := by rw [h_exp_simplify]
      _ = x := by rw [h_exp_log]
  
  apply h_final
