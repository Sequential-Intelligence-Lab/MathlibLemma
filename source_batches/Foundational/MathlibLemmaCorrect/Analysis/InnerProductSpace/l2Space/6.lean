import Mathlib

theorem lp.inner_eq_integral_finset {ι 𝕜 : Type*} [Fintype ι] [RCLike 𝕜]
    {G : ι → Type*} [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f g : lp G 2) :
    ⟪f, g⟫ = ∑ i, ⟪f i, g i⟫ := by
  sorry
