import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 78. LipschitzWith under change of norm on finite-dimensional spaces
lemma LipschitzWith_of_equivNorm
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [PseudoMetricSpace F]
    {C : ℝ≥0} {f : E → F}
    (hf : LipschitzWith C f) :
    ∀ (n₁ n₂ : E → ℝ), (∀ x, n₁ x ≤ 2 * n₂ x) →
      LipschitzWith (2 * C) f := by
  sorry
