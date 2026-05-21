import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


theorem integral_id_pow (a b : ℝ) (n : ℕ) :
    ∫ x in a..b, x^n =
      (b^(n + 1) - a^(n + 1)) / (n + 1) := by
  rw [integral_pow]
  all_goals norm_cast