import Mathlib

theorem taylor_mean_remainder_bound_symm
    {f : ℝ → E} {a b C x : ℝ} {n : ℕ} (hab : b ≤ a)
    (hf : ContDiffOn ℝ (n + 1) f (Icc b a)) (hx : x ∈ Icc b a)
    (hC : ∀ y ∈ Icc b a, ‖iteratedDerivWithin (n + 1) f (Icc b a) y‖ ≤ C) :
    ‖f x - taylorWithinEval f n (Icc b a) b x‖
      ≤ C * (a - x) ^ (n + 1) / n ! := by
  sorry
