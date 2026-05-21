import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 19. Lipschitz of restriction of LipschitzWith to an affine subspace
lemma LipschitzWith.restrict_affineSubspace
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [PseudoMetricSpace F]
    {C : ℝ≥0} {f : E → F} (hf : LipschitzWith C f)
    (K : AffineSubspace ℝ E) :
    LipschitzWith C (fun x : K => f x) := by
  sorry
