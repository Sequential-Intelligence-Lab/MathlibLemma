import Mathlib

open scoped BigOperators

open Real Set

theorem taylor_mean_remainder_cauchy_abs
    {f : ℝ → ℝ} {x x₀ : ℝ} {n : ℕ}
    (hx : x₀ < x)
    (hf : ContDiffOn ℝ n f (Icc x₀ x))
    (hf' :
      DifferentiableOn ℝ (iteratedDerivWithin n f (Icc x₀ x)) (Ioo x₀ x)) :
    ∃ x' ∈ Ioo x₀ x,
      |f x - taylorWithinEval f n (Icc x₀ x) x₀ x|
        =
          |iteratedDerivWithin (n + 1) f (Icc x₀ x) x'|
            * ((|x - x'| : ℝ) ^ n / (Nat.factorial n : ℝ)) * |x - x₀| := by
  sorry