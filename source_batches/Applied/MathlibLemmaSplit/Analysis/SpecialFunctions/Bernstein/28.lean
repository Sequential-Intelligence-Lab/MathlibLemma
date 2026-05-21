import Mathlib

-- 29. Gauge of convex hull equals gauge of original set
lemma gauge_convexHull
    {E : Type*} [Semiring ℝ] [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
    (U : Set E) :
    gauge (convexHull ℝ U) = gauge U := by
  sorry
