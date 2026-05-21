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
lemma riemannianEDist_le_lipschitz_constant_mul_edist
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsContMDiffRiemannianBundle I 1 E (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {φ : M → E} (L : ℝ≥0∞)
    (hφ : ∀ x, ‖mfderiv I 𝓘(ℝ, E) φ x‖ₑ ≤ L)
    (hx : x ∈ (chartAt H x).source) (hy : y ∈ (chartAt H x).source) :
    riemannianEDist I x y ≤ L * edist (φ x) (φ y) := by
  sorry
