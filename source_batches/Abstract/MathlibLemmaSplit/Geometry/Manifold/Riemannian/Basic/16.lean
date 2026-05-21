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
lemma riemannianEDist_le_integral_norm_mfderiv
    [ChartedSpace H M] [EMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {γ : ℝ → M} {a b : ℝ}
    (hγ : ContMDiffOn I I 1 γ (Icc a b))
    (hxa : γ a = x) (hyb : γ b = y) :
    riemannianEDist I x y ≤
      ∫⁻ t in Icc a b, ‖mfderivWithin I I γ (Icc a b) t 1‖ₑ := by
  sorry

/-! ### Relations with standard distance on vector spaces -/

variable {x y : E}
