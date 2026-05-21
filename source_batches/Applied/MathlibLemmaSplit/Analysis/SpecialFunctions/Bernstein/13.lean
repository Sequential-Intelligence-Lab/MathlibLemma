import Mathlib

-- 14. Characterization of convergence in gauge topology in terms of seminorms
lemma tendsto_iff_tendsto_gauge_family
    {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]
    [LocallyConvexSpace ℝ E]
    {α : Type*} {l : Filter α} {u : α → E} {x : E} :
    Tendsto u l (𝓝 x) ↔
      ∀ (U ∈ (𝓝 (0 : E))),
        Convex ℝ U →
          (∀ᶠ n in l, gauge U (u n - x) < 1) := by
  sorry
