import Mathlib

lemma hasDerivAt_sqrt_real {x : ℝ} (hx : x ≠ 0) :
    HasDerivAt Real.sqrt (1 / (2 * Real.sqrt x)) x := by
  sorry
