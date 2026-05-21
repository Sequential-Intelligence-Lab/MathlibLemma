import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 33. Dual of a direct sum is direct sum of duals (finite index)
lemma StrongDual.directSum_equiv {𝕜 ι : Type*} [Fintype ι] [DecidableEq ι]
    {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace 𝕜 (E i)]
    [RCLike 𝕜] :
    StrongDual 𝕜 (ι →ᵀ E) ≃ₗᵢ[𝕜] (∀ i, StrongDual 𝕜 (E i)) := by
  sorry
