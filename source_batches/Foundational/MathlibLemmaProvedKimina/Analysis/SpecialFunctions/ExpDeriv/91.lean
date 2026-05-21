import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.deriv_exp_sub (a : ℝ) :
    deriv (fun t => Real.exp (t - a)) = fun t => Real.exp (t - a) := by
  funext x
  simp [Real.deriv_exp, deriv_sub, deriv_id'', mul_comm]
  all_goals try { ring }