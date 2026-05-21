import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 63. If f is Lipschitz and nonexpansive (C ≤ 1), it is a contraction on small balls
lemma LipschitzWith.contractionOn_ball
    {E : Type*} [PseudoMetricSpace E]
    {C : ℝ≥0} {f : E → E}
    (hf : LipschitzWith C f) (hC : (C : ℝ) < 1) (x₀ : E) :
    ∃ r > 0, ∀ x ∈ Metric.ball x₀ r, f x ∈ Metric.ball x₀ r := by
  sorry
