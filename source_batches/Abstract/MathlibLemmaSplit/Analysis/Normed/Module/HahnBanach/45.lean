import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 46. StrongDual minimal norm among extensions
lemma exists_extension_norm_minimal {𝕜 E : Type*} [IsROrC 𝕜]
    [SeminormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (f : StrongDual 𝕜 p) :
    ∃ g : StrongDual 𝕜 E, (∀ x : p, g x = f x) ∧
      ∀ h : StrongDual 𝕜 E, (∀ x : p, h x = f x) → ‖g‖ ≤ ‖h‖ := by
  sorry
