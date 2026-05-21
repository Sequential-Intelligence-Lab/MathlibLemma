import Mathlib

theorem lp.inner_self_eq_norm_sq {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : lp G 2) :
    ⟪f, f⟫ = (‖f‖ ^ 2 : ℝ) := by
  sorry
