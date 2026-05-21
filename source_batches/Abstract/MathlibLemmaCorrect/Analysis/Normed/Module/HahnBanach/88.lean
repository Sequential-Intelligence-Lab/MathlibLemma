import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 89. StrongDual is dual of dual (finite-dimensional reflexive case)
lemma StrongDual.dual_dual_equiv {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [FiniteDimensional 𝕜 E] :
    E ≃ₗᵢ[𝕜] StrongDual 𝕜 (StrongDual 𝕜 E) := by
  sorry
