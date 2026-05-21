import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 48. Lipschitz regularity of projection onto a closed convex set in Hilbert space
lemma lipschitzWith_projection_convex
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (s : Set E) (hs : Convex ℝ s) (hsc : IsClosed s) (hne : s.Nonempty) :
    LipschitzWith 1 (fun x => Metric.proj s x) := by
  sorry
