import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 59. Total variation of Lipschitz scalar function on interval is ≤ C * length
lemma LipschitzWith.totalVariation_le
    {f : ℝ → ℝ} {C : ℝ≥0} (hf : LipschitzWith C f)
    {a b : ℝ} (hab : a ≤ b) :
    Measure.totalVariation (Measure.map f (Measure.restrict Measure.real (Set.Icc a b)))
      ≤ C * (b - a) := by
  sorry
