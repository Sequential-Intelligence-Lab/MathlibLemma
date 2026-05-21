import Mathlib

lemma Real.log_eq_log_iff {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    Real.log x = Real.log y ↔ x = y := by
  constructor
  · intro h
    have := congrArg Real.exp h
    simpa [Real.exp_log hx, Real.exp_log hy] using this
  · intro h
    simpa [h]
