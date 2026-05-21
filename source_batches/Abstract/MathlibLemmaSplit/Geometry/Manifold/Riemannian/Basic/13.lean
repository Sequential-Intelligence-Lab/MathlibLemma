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
lemma riemannianEDist_le_of_paths
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {γ₁ γ₂ : ℝ → M} {a b : ℝ}
    (h₁ : γ₁ a = x) (h₂ : γ₁ b = y)
    (h₃ : γ₂ a = x) (h₄ : γ₂ b = y)
    (hpath₁ : ContMDiffOn I I 1 γ₁ (Icc a b))
    (hpath₂ : ContMDiffOn I I 1 γ₂ (Icc a b))
    (hle : pathELength I γ₁ a b ≤ pathELength I γ₂ a b) :
    riemannianEDist I x y ≤ pathELength I γ₂ a b := by
  sorry
