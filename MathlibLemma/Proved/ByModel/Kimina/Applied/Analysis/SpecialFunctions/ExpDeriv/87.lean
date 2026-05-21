import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.deriv_const_mul_exp (c : ℝ) :
    deriv (fun t => c * Real.exp t) = fun t => c * Real.exp t := by
  funext x
  simp [deriv_const_mul, Real.deriv_exp, Real.differentiableAt_exp]