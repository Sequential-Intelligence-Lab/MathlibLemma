import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 36. StrongDual preserves finite products
lemma StrongDual.pi_equiv {𝕜 : Type*} [RCLike 𝕜]
    {ι : Type*} [Fintype ι]
    {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace 𝕜 (E i)] :
    StrongDual 𝕜 (∀ i, E i) ≃ₗᵢ[𝕜] (∀ i, StrongDual 𝕜 (E i)) := by
  sorry
