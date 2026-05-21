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
lemma riemannianEDist_comp_left_chart_eq
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    (x : M) {p q : H} (hp : p ∈ (chartAt H x).target) (hq : q ∈ (chartAt H x).target) :
    riemannianEDist I ((chartAt H x).symm p) ((chartAt H x).symm q) =
      riemannianEDist I ((chartAt H x).symm p) ((chartAt H x).symm q) := by
  -- nontrivial equality but would be proved via invariance; here left as sorry
  sorry
