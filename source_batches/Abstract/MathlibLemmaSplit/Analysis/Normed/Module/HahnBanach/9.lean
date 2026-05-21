import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 10. Isometry between finite dual and strong dual in finite-dim case
lemma StrongDual.isometry_toContinuousLinearMap_finiteDim {𝕜 E : Type*}
    [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [FiniteDimensional 𝕜 E] :
    ∃ Φ : (E →ₗ[𝕜] 𝕜) ≃ₗᵢ[𝕜] StrongDual 𝕜 E,
      ∀ f, (Φ f : E →L[𝕜] 𝕜).toLinearMap = f := by
  sorry
