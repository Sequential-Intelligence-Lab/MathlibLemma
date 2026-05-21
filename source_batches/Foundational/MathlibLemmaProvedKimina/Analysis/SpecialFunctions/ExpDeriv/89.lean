import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.deriv_exp_add (a : ℝ) :
    deriv (fun t => Real.exp (t + a)) = fun t => Real.exp (t + a) := by
  funext x
  have h1 : deriv (fun (t : ℝ) => Real.exp (t + a)) x = Real.exp (x + a) := by
    have h2 : (fun (t : ℝ) => Real.exp (t + a)) = fun (t : ℝ) => Real.exp t * Real.exp a := by
      funext t
      have h3 : Real.exp (t + a) = Real.exp t * Real.exp a := by
        rw [Real.exp_add]
      exact h3
    rw [h2]
    simp [Real.deriv_exp, deriv_mul, deriv_id'', mul_comm]
    all_goals try { 
      have h3 : Real.exp (x + a) = Real.exp x * Real.exp a := by
        rw [Real.exp_add]
      rw [h3]
      all_goals try { ring_nf }
      all_goals try { field_simp }
      all_goals try { linarith }
    }
  exact h1