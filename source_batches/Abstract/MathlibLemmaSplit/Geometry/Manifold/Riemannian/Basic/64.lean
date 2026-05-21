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
lemma riemannianEDist_tendsto_of_extChartAt_tendsto
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) {u : ℕ → M}
    (hu : Tendsto (fun n => extChartAt I x (u n)) atTop (𝓝 (extChartAt I x x))) :
    Tendsto (fun n => riemannianEDist I x (u n)) atTop (𝓝 0) := by
  sorry
