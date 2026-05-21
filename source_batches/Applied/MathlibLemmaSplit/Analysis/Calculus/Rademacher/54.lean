import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 55. Rademacher theorem on manifolds via coordinate charts (sketch-level lemma)
lemma ae_differentiableAt_chartedSpace
    {H M F : Type*}
    [NormedAddCommGroup H] [NormedSpace ℝ H] [FiniteDimensional ℝ H]
    [TopologicalSpace M] [ChartedSpace H M]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    (μ : Measure M) [SigmaFinite μ]
    {f : M → F}
    (hf : ∀ x, ∃ C : ℝ≥0, LipschitzWith C
      ((chartAt H x).toLocalEquiv ∘ f ∘ (chartAt H x).symm)) :
    ∀ᵐ x ∂μ, ∃ L : H →L[ℝ] F,
      HasFDerivAt (fun y => f ((chartAt H x).invFun y)) L
        ((chartAt H x) x) := by
  sorry
