import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 45. Lipschitz regularity of signed distance in an inner product space
lemma lipschitzWith_signedDist
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (s : Set E) (hs : Convex ℝ s) (hnonempty : s.Nonempty) :
    ∃ C : ℝ≥0, LipschitzWith C (fun x => Real.signedDist x s) := by
  sorry
