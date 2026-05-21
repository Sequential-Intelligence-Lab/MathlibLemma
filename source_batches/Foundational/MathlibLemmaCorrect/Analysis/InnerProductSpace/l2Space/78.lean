import Mathlib

theorem lp.inner_le_mul_norm {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f g : lp G 2) :
    ‖⟪f, g⟫‖ ≤ ‖f‖ * ‖g‖ := by
  sorry
