import Mathlib

lemma Real.isLittleO_log_pow_atTop (n : ℕ) :
    Real.log =o[Filter.atTop] (fun x : ℝ => x ^ n) := by
  sorry
