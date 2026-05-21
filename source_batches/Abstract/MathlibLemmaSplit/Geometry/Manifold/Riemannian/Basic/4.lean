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
lemma riemannianEDist_lt_of_mem_ball_extChartAt
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) (r : ℝ≥0∞) {y : M}
    (hy : extChartAt I x y ∈ EMetric.ball (extChartAt I x x) r) :
    riemannianEDist I x y < ∞ := by
  sorry
