import Mathlib

open Filter
open TopologicalSpace

-- 47. A lemma giving a dominated convergence style estimate for gauges
lemma gauge_dominated_convergence
    {E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [LocallyConvexSpace ℝ E]
    {α : Type*} {I : Type*} {l : Filter α}
    (U : Set E) (hU₀ : U ∈ nhds (0 : E)) (hUc : Convex ℝ U)
    (u : α → I → E) (f : I → E)
    (h : ∀ᶠ n in l, ∀ x, gauge U (u n x - f x) ≤ 1) :
    ∀ x, Tendsto (fun n => u n x) l (nhds (f x)) → True := by
  sorry