import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.log_le_log_of_abs_le_abs {x y : ℝ}
    (hx : 0 < |x|) (hy : 0 < |y|) (hxy : |x| ≤ |y|) :
    Real.log |x| ≤ Real.log |y| := by
  have h_main : Real.log |x| ≤ Real.log |y| := by
    -- Use the property of the logarithm function being increasing on positive reals
    apply Real.log_le_log
    · -- Prove that 0 < |x|
      exact hx
    · -- Prove that |x| ≤ |y|
      exact hxy
  -- The result follows directly from the established inequality
  exact h_main
