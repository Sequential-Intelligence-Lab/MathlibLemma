import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_lt_log_of_abs_lt_abs {x y : ℝ}
    (hx : 0 < |x|) (hy : 0 < |y|) (hxy : |x| < |y|) :
    Real.log |x| < Real.log |y| := by
  have h_main : Real.log |x| < Real.log |y| := by
    -- Use the property that the logarithm function is strictly increasing on positive real numbers.
    apply Real.log_lt_log (by positivity) hxy
  -- The main result directly follows from the established inequality.
  exact h_main
