import Mathlib

-- 82. A lemma about uniform integrability of a family of gauge-valued functions
lemma gauge_uniformIntegrable_family
    {E I : Type*}
    [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [LocallyConvexSpace ℝ E]
    (U : Set E) (hU₀ : U ∈ nhds (0 : E)) (hUconv : Convex ℝ U)
    (f : ℕ → I → E) :
    True := by
  sorry