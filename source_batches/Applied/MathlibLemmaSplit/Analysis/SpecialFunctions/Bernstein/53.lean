import Mathlib

-- 54. A lemma about the uniform continuity of gauge on bounded subsets
lemma gauge_uniformContinuous_on_bounded
    {E : Type*} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E] [LocallyConvexSpace ℝ E]
    (U : Set E) (hU₀ : U ∈ 𝓝 (0 : E)) (hUconv : Convex ℝ U) :
    ∀ R > 0, UniformContinuousOn (gauge U) {x : E | gauge U x ≤ R} := by
  sorry
