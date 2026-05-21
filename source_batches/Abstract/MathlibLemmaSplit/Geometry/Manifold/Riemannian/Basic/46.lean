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
lemma riemannianEDist_le_pathELength_extChartAt_symm
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    (x : M) {γ : ℝ → E} {a b : ℝ}
    (hγ : ContDiffOn ℝ 1 γ (Icc a b))
    (hxa : (extChartAt I x).symm (γ a) = x)
    (hyb : True) :
    riemannianEDist I x ((extChartAt I x).symm (γ b)) ≤
      pathELength I ((extChartAt I x).symm ∘ γ) a b := by
  sorry

/-! ### Constructing metrics from Riemannian structures -/
