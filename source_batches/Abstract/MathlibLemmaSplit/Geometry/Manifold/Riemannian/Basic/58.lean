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
lemma compact_closedBall_riemannianEDist
    [ChartedSpace H M] [EMetricSpace M]
    [ProperSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) (r : ℝ≥0∞) :
    IsCompact {y : M | riemannianEDist I x y ≤ r} := by
  sorry
