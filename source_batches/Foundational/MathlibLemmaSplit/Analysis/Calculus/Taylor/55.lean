import Mathlib

theorem taylor_mean_remainder_bound_abs
    {f : ℝ → ℝ} {a b C x : ℝ} {n : ℕ} (hab : a ≤ b)
    (hf : ContDiffOn ℝ (n + 1) f (Icc a b)) (hx : x ∈ Icc a b)
    (hC : ∀ y ∈ Icc a b, |iteratedDerivWithin (n + 1) f (Icc a b) y| ≤ C) :
    |f x - taylorWithinEval f n (Icc a b) a x|
      ≤ C * |x - a| ^ (n + 1) / n ! := by
  sorry
