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
lemma emetric_closedBall_eq_riemannianEDist_ball
    [ChartedSpace H M] [T3Space M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    (x : M) (r : ℝ≥0∞) :
    letI _ : EMetricSpace M := EmetricSpace.ofRiemannianMetric I M
    {y : M | edist x y ≤ r} = {y : M | riemannianEDist I x y ≤ r} := by
  intro h
  sorry
