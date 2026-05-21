import Mathlib

-- 10. Bernstein approximation of a linear function is exact
lemma bernsteinApproximation_linear
    (a b : ℝ) :
    ∀ n, bernsteinApproximation n (ContinuousMap.comp (ContinuousMap.id ℝ _) (by
      classical
      refine (ContinuousMap.const _ a + ContinuousMap.id _ * ContinuousMap.const _ b)
    ) ) =
      (by
        classical
        exact (ContinuousMap.const _ a + ContinuousMap.id _ * ContinuousMap.const _ b)) := by
  sorry
