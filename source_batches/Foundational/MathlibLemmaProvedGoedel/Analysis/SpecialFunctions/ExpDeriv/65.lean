import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem Complex.iteratedDeriv_exp (n : ℕ) :
    iteratedDeriv n Complex.exp = Complex.exp := by
  have h_main : iteratedDeriv n Complex.exp = Complex.exp := by
    have h : ∀ n : ℕ, iteratedDeriv n Complex.exp = Complex.exp := by
      intro n
      induction n with
      | zero =>
        simp [iteratedDeriv_zero]
      | succ n ih =>
        rw [iteratedDeriv_succ]
        rw [ih]
        -- The derivative of Complex.exp is Complex.exp
        simp [Complex.deriv_exp]
        <;>
        simp_all [Complex.exp_ne_zero]
        <;>
        try norm_num
        <;>
        try ring
        <;>
        try field_simp
        <;>
        try linarith
    exact h n
  
  exact h_main