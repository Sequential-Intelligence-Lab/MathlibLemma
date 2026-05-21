import Mathlib

-- 26. A lower semi-continuity property of gauge
lemma gauge_lowerSemicontinuous
    {E : Type*} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
    (U : Set E) (hU : Convex ℝ U) :
    IsLowerSemicontinuous (gauge U) := by
  sorry
