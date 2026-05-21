import Mathlib

-- 27. Gauge is continuous away from the boundary of `U`
lemma gauge_continuous_on_compl
    {E : Type*} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
    (U : Set E) (hU : IsOpen U) (hUconv : Convex ℝ U) :
    ContinuousOn (gauge U) (Uᶜ) := by
  sorry
