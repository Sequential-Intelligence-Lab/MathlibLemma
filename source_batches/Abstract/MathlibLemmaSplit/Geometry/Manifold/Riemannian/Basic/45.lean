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
lemma pathELength_segment_extChartAt_le_riemannianEDist
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) (y : M) :
    ∃ γ : ℝ → M,
      γ 0 = x ∧ γ 1 = y ∧
      pathELength I γ 0 1 ≤ riemannianEDist I x y + 1 := by
  sorry
