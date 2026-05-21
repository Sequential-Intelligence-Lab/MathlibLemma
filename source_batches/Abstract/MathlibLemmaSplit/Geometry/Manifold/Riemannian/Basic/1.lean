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
lemma riemannianEDist_eq_zero_of_locally_const
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContMDiffRiemannianBundle I 1 E (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {γ : ℝ → M} {a b : ℝ} (hγ : ∀ t ∈ Icc a b, γ t = γ a) :
    riemannianEDist I (γ a) (γ b) = 0 := by
  sorry
