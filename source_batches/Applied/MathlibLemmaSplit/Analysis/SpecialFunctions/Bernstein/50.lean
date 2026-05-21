import Mathlib

-- 51. A lemma that the map `(x,y) ↦ gauge U (x - y)` is continuous
lemma continuous_gauge_sub
    {E : Type*} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
    (U : Set E) (hU₀ : U ∈ 𝓝 (0 : E)) (hUconv : Convex ℝ U) :
    Continuous fun p : E × E => gauge U (p.1 - p.2) := by
  sorry
