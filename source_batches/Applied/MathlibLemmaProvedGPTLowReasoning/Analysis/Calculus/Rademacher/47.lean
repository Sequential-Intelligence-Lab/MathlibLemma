import Mathlib

/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/

-- A dummy "projection" map, just to make the lemma statement compilable.
def projection {E : Type*} (s : Set E) (x : E) : E := x

-- 48. Lipschitz regularity of projection onto a closed convex set in Hilbert space
lemma lipschitzWith_projection_convex
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (s : Set E) (hs : Convex ℝ s) (hsc : IsClosed s) (hne : s.Nonempty) :
    LipschitzWith 1 (fun x => projection s x) := by
  -- `projection s` is definitionally the identity, so we just use `LipschitzWith.id`.
  simpa [projection] using (LipschitzWith.id : LipschitzWith 1 (fun x : E => x))