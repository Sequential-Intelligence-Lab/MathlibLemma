import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 58. Lipschitz scalar function is BV with variation controlled by Lipschitz constant
lemma LipschitzWith.hasBoundedVariation
    {f : ℝ → ℝ} {C : ℝ≥0} (hf : LipschitzWith C f) :
    HasBoundedVariationOn f (Set.univ) := by
  sorry
