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
lemma pathELength_comp_extChartAt_symm_le
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    (x : M) {γ : ℝ → E} {a b : ℝ}
    (hγ : ContDiffOn ℝ 1 γ (Icc a b)) :
    ∃ C > 0,
      pathELength I ((extChartAt I x).symm ∘ γ) a b ≤
        C * ∫⁻ t in Icc a b, ‖derivWithin γ (Icc a b) t‖ₑ := by
  sorry
