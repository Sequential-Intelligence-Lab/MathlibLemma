import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


lemma Real.log_add_lt_log_add {x y z : ℝ}
    (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) (hxy : x < y) :
    Real.log (x + z) < Real.log (y + z) := by 
  have h1 : x + z > 0 := by linarith
  have h2 : y + z > 0 := by linarith
  have h3 : x + z < y + z := by linarith
  apply Real.log_lt_log
  all_goals linarith