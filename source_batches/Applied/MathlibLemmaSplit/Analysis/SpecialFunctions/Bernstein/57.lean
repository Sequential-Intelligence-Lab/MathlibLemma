import Mathlib

-- 58. A lemma about continuity of the map `x ↦ gauge U (f x)` for continuous `f`
lemma continuous_gauge_comp
    {E F : Type*} [TopologicalSpace E] [TopologicalSpace F]
    [AddCommGroup F] [Module ℝ F]
    (U : Set F) (hU₀ : U ∈ 𝓝 (0 : F)) (hUconv : Convex ℝ U)
    (f : E → F) (hf : Continuous f) :
    Continuous fun x => gauge U (f x) := by
  sorry
