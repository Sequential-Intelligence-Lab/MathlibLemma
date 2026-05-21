import Mathlib

open scoped RealInnerProductSpace

lemma EuclideanSpace.ball_zero_eq_inner
    {n : Type*} [Fintype n]
    (r : ℝ) (hr : 0 ≤ r) :
    Metric.ball (0 : EuclideanSpace ℝ n) r =
      {x : EuclideanSpace ℝ n |
        inner (𝕜 := ℝ) (E := EuclideanSpace ℝ n) x x < r ^ 2} := by
  ext x
  simp only [Metric.ball, Set.mem_setOf_eq, dist_eq_norm, sub_zero]
  have hx : 0 ≤ ‖x‖ := norm_nonneg x
  constructor
  · intro h
    have hsq : ‖x‖ ^ 2 < r ^ 2 :=
      (sq_lt_sq).2 (by simpa [abs_of_nonneg hx, abs_of_nonneg hr] using h)
    simpa [real_inner_self_eq_norm_sq] using hsq
  · intro h
    have hsq : ‖x‖ ^ 2 < r ^ 2 := by
      simpa [real_inner_self_eq_norm_sq] using h
    have habs : |‖x‖| < |r| := (sq_lt_sq).1 hsq
    simpa [abs_of_nonneg hx, abs_of_nonneg hr] using habs
