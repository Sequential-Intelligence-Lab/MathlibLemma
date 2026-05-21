import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 60. Lipschitz scalar function is absolutely continuous on compact interval
lemma LipschitzWith.absolutelyContinuousOn
    {f : ℝ → ℝ} {C : ℝ≥0} (hf : LipschitzWith C f)
    {a b : ℝ} (hab : a ≤ b) :
    MeasureTheory.AbsolutelyContinuousOn f (Set.Icc a b) := by
  sorry
