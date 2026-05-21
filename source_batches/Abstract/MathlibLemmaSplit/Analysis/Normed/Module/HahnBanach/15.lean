import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 16. Extension of linear map from quotient using Hahn–Banach
lemma exists_extension_from_quot_of_finiteDim {𝕜 E F : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    (p : Submodule 𝕜 E) [FiniteDimensional 𝕜 (E ⧸ p)]
    (f : E ⧸ p →L[𝕜] F) :
    ∃ g : E →L[𝕜] F, g.comp (Submodule.subtypeL _) = f.comp (Submodule.mkQ _) := by
  sorry
