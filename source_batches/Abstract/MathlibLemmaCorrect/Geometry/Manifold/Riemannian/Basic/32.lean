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
lemma riemannianEDist_le_of_comp_tendsto
    [EMetricSpace M] [TopologicalSpace G]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    [IsRiemannianManifold I M]
    {f : G → M} {g : Filter G} {z : G}
    (hf : Tendsto f g (𝓝 x)) :
    Tendsto (fun w => riemannianEDist I (f w) y) g (𝓝 (riemannianEDist I x y)) := by
  sorry

/-! ### Norms on tangent spaces and their interaction with mfderiv -/
