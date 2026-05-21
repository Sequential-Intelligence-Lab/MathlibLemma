import Mathlib

lemma Real.rpow_clamp (x y : ℝ) (a b : ℝ) :
    (Real.clamp x a b) ^ y = Real.clamp (x ^ y) (a ^ y) (b ^ y) := by
  sorry
