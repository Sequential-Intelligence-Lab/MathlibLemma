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
lemma extChartAt_locallyBiLipschitz
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsContinuousRiemannianBundle E (fun x : M => TangentSpace I x)]
    [IsManifold I 1 M]
    (x : M) :
    ∃ s ∈ 𝓝 x, ∃ C > (0 : ℝ≥0),
      (∀ y z ∈ s, riemannianEDist I y z ≤ C * edist (extChartAt I x y) (extChartAt I x z))
      ∧
      (∀ y z ∈ s, edist (extChartAt I x y) (extChartAt I x z) ≤
        C * riemannianEDist I y z) := by
  sorry
