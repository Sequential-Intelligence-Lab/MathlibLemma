import Mathlib

-- 47. A lemma giving a dominated convergence style estimate for gauges
lemma gauge_dominated_convergence
    {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [LocallyConvexSpace ℝ E]
    {α : Type*} {l : Filter α}
    (U : Set E) (hU₀ : U ∈ 𝓝 (0 : E)) (hUc : Convex ℝ U)
    (u : α → I → E) (f : I → E)
    (h : ∀ᶠ n in l, ∀ x, gauge U (u n x - f x) ≤ 1) :
    ∀ x, Tendsto (fun n => u n x) l (𝓝 (f x)) → True := by
  sorry
