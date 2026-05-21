import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 90. Lipschitz regularity of barycenter map for probability measures with uniformly bounded support
lemma lipschitz_barycenter_uniform_support
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E]
    (μ : ℝ →ᵐᵐ Measure E) (R : ℝ)
    (hμ : ∀ t, (μ t) (Metric.ball 0 R) = 1) :
    ∃ C : ℝ≥0, LipschitzWith C (fun t => Measure.barycenter (μ t)) := by
  sorry
