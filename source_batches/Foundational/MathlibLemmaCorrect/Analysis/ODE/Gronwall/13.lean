import Mathlib

lemma gronwallBound_zero_x {δ K ε : ℝ} :
    gronwallBound δ K ε 0 = δ := by
  simpa using gronwallBound_x0 δ K ε
