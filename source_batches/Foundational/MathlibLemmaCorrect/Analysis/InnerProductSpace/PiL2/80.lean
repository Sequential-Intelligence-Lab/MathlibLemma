import Mathlib

lemma EuclideanSpace.sphere_zero_eq_inner
    {n : Type*} [Fintype n]
    (r : ℝ) (hr : 0 ≤ r) :
    Metric.sphere (0 : EuclideanSpace ℝ n) r =
      {x | ⟪x, x⟫_ℝ = r ^ 2} := by
  sorry
