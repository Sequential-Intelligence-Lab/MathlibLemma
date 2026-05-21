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
lemma riemannianEDist_le_of_l1_bound_mfderivWithin'
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle fun x : M => TangentSpace I x]
    [IsRiemannianManifold I M]
    {γ : ℝ → M} {s : Set ℝ} {a b : ℝ}
    (hγ : ContMDiffOn I I 1 γ (s ∩ Icc a b))
    (hs : Icc a b ⊆ s)
    (bound : ℝ≥0∞)
    (hbound :
      ∫⁻ t in Icc a b, ‖mfderivWithin I I γ s t 1‖ₑ ≤ bound) :
    riemannianEDist I (γ a) (γ b) ≤ bound := by
  sorry
