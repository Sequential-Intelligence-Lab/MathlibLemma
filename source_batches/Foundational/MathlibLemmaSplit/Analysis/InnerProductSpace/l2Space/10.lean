import Mathlib

theorem lp.inner_tsum_left {ι κ 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : κ → lp G 2) (g : lp G 2)
    (hf : Summable fun k => f k) :
    ⟪∑' k, f k, g⟫ = ∑' k, ⟪f k, g⟫ := by
  sorry
