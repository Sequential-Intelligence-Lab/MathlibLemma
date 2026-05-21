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
lemma riemannianEDist_extChartAt_eq_edist_in_model_space
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    (x : M) {y z : M}
    (hy : y ∈ (chartAt H x).source) (hz : z ∈ (chartAt H x).source) :
    riemannianEDist I y z =
      riemannianEDist I ((chartAt H x).symm (extChartAt I x y))
        ((chartAt H x).symm (extChartAt I x z)) := by
  sorry
