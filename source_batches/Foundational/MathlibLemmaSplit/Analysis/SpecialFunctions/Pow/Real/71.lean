import Mathlib

lemma Real.rpow_continuous_at {x y : ℝ} :
    ContinuousAt (fun p : ℝ × ℝ => p.1 ^ p.2) (x, y) := by
  sorry
