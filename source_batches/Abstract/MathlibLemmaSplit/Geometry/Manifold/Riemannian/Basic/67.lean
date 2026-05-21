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
lemma riemannianEDist_bounded_under_chart
    [ChartedSpace H M] [EMetricSpace M]
    [ProperSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) :
    ∀ᶠ y in 𝓝 x, riemannianEDist I x y ≤ 1 := by
  sorry
