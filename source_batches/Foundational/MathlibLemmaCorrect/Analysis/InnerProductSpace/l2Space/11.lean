import Mathlib

theorem lp.inner_tsum_right {ι κ 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : lp G 2) (g : κ → lp G 2)
    (hg : Summable fun k => g k) :
    ⟪f, ∑' k, g k⟫ = ∑' k, ⟪f, g k⟫ := by
  sorry
