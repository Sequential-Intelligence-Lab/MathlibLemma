import Mathlib


variable
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
  {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
  {H : Type*} [TopologicalSpace H]
  {M : Type*} [TopologicalSpace M]
  {I : ModelWithCorners ℝ E H}
  {J : ModelWithCorners ℝ F H}
  {x y z : M}

/-! ### Riemannian distance and basic properties -/
lemma mfderiv_extChartAt_symmetric_bound
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    (x : M) :
    ∃ C > 0, ∀ᶠ y in 𝓝 x,
      ‖mfderiv I 𝓘(ℝ, E) (extChartAt I x) y‖ ≤ C
      ∧ ‖mfderiv 𝓘(ℝ, E) I (extChartAt I x).symm (extChartAt I x y)‖ ≤ C := by
  sorry
