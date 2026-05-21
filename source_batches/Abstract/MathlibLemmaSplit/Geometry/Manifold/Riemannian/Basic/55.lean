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
lemma riemannianEDist_le_of_mem_ball_chart
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) (r : ℝ≥0∞) {y : M}
    (hy : extChartAt I x y ∈ EMetric.ball (extChartAt I x x) r) :
    riemannianEDist I x y ≤ r := by
  sorry
