import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 48. StrongDual of completion is isometry with completion of StrongDual
lemma StrongDual.completion_equiv {𝕜 E : Type*} [RCLike 𝕜]
    [SeminormedAddCommGroup E] [NormedSpace 𝕜 E] :
    StrongDual 𝕜 (UniformSpace.Completion E) ≃ₗᵢ[𝕜]
      UniformSpace.Completion (StrongDual 𝕜 E) := by
  sorry
