import Mathlib

-- 95. A lemma about convergence rate for C^2 functions using variance identity
lemma bernsteinApproximation_rate_C2
    (f : ℝ → ℝ) (hf : ContDiff ℝ 2 f)
    (hbound : ∀ x ∈ Set.Icc (0 : ℝ) 1, |deriv^[2] f x| ≤ 1) :
    ∃ C > 0, ∀ n ≥ 1,
      ‖bernsteinApproximation n (ContinuousMap.comp f ContinuousMap.subtypeVal)
         - ContinuousMap.comp f ContinuousMap.subtypeVal‖ ≤ C / n := by
  sorry
