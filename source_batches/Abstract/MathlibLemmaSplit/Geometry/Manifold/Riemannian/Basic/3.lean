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
lemma riemannianEDist_le_edist_extChartAt_of_mem_source
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    {x y : M} (hx : x ∈ (chartAt H x).source) (hy : y ∈ (chartAt H x).source) :
    ∃ C > (0 : ℝ≥0),
      riemannianEDist I x y ≤ C * edist (extChartAt I x x) (extChartAt I x y) := by
  sorry
