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
lemma mfderiv_comp_riemannian_norm_le
    [ChartedSpace H M] [PseudoEMetricSpace M]
    [RiemannianBundle (fun x : M => TangentSpace I x)]
    (f : M → E) (g : E → F) (x : M) :
    ‖mfderiv I 𝓘(ℝ, F) (fun y => g (f y)) x‖ₑ ≤
      ‖mfderiv I 𝓘(ℝ, E) f x‖ₑ * ‖fderiv ℝ g (f x)‖ₑ := by
  sorry
