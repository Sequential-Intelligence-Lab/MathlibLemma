import Mathlib

-- 36. A lemma showing that uniform convergence in gauge implies uniform convergence in topology
lemma tendsto_uniform_gauge_to_uniform
    {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [LocallyConvexSpace ℝ E]
    {α : Type*} {l : Filter α} (u : α → C(I, E)) (f : C(I, E))
    (h : ∀ (U ∈ 𝓝 (0 : E)), Convex ℝ U →
      (∀ᶠ n in l, ∀ x : I, gauge U (u n x - f x) < 1)) :
    Tendsto u l (𝓝 f) := by
  sorry
