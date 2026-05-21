import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 56. Density of differentiability points of Lipschitz function on manifold
lemma dense_differentiableAt_on_manifold
    {H M : Type*}
    [NormedAddCommGroup H] [NormedSpace ℝ H] [FiniteDimensional ℝ H]
    [TopologicalSpace M] [ChartedSpace H M]
    (μ : Measure M) [SigmaFinite μ]
    {f : M → ℝ}
    (hf : ∀ x, ∃ C : ℝ≥0, LipschitzWith C
      ((chartAt H x).toLocalEquiv ∘ f ∘ (chartAt H x).symm)) :
    Dense {x : M | DifferentiableAt ℝ f x} := by
  sorry
