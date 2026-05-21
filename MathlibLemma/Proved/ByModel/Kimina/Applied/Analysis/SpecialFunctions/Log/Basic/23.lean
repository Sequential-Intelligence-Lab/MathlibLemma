import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem Real.log_lt_log_of_abs_lt_abs {x y : ℝ}
    (hx : 0 < |x|) (hy : 0 < |y|) (hxy : |x| < |y|) :
    Real.log |x| < Real.log |y| := by
  apply Real.log_lt_log
  all_goals
    try assumption
    try linarith