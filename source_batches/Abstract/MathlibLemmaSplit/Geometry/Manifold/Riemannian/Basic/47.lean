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
lemma edist_eq_riemannianEDist_of_ofRiemannianMetric
    [ChartedSpace H M] [RegularSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    (x y : M) :
    letI _ : PseudoEMetricSpace M := PseudoEmetricSpace.ofRiemannianMetric I M
    edist x y = riemannianEDist I x y := by
  intro h
  sorry
