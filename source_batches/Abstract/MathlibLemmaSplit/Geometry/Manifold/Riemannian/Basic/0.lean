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
lemma riemannianEDist_le_of_subpath
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContMDiffRiemannianBundle I ∞ E (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {γ : ℝ → M} {a b c d : ℝ} (hγ : ContMDiffOn I I 1 γ (Icc (min a b) (max c d)))
    (hmono : a ≤ b → c ≤ d) (habc : a ≤ c) (hbd : d ≤ b) :
    riemannianEDist I (γ c) (γ d) ≤ riemannianEDist I (γ a) (γ b) := by
  sorry
