import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Complex.deriv_const_mul_exp (c : ℂ) :
    deriv (fun z => c * Complex.exp z) = fun z => c * Complex.exp z := by
  funext z
  simp [deriv_const_mul, Complex.hasDerivAt_exp]