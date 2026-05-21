import Mathlib

-- 75. A lemma: uniform convergence implies convergence in each gauge
lemma tendsto_uniform_iff_gauge
    {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [LocallyConvexSpace ℝ E]
    {α : Type*} {l : Filter α}
    (u : α → C(I, E)) (f : C(I, E)) :
    Tendsto u l (𝓝 f) ↔
    ∀ (U ∈ 𝓝 (0 : E)), Convex ℝ U →
      (∀ᶠ n in l, ∀ x, gauge U (u n x - f x) < 1) := by
  sorry
