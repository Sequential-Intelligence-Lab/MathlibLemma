import Mathlib

theorem Complex.hasDerivAt_log_exp {z : ℂ} (hz : z ≠ 0) :
    HasDerivAt (fun w => Complex.log (Complex.exp w)) 1 z := by
  sorry
