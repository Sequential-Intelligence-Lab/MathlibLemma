import Mathlib

theorem lp.inner_eq_zero_iff {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*} [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f g : lp G 2) :
    ⟪f, g⟫ = 0 ↔ ∑' i, ⟪f i, g i⟫ = 0 := by
  sorry
