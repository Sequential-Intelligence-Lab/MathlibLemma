import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Complex.deriv_exp_add (a : ℂ) :
    deriv (fun z => Complex.exp (z + a)) = fun z => Complex.exp (z + a) := by
  funext z
  simp [Complex.deriv_exp, deriv_add, deriv_id'', Complex.differentiableAt_exp, add_left_inj]