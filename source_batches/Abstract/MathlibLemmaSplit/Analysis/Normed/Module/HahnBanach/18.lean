import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 19. Characterization of StrongDual via Hahn–Banach extension property
lemma StrongDual.characterization_via_extension {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] :
    (∀ (p : Submodule 𝕜 E) (f : StrongDual 𝕜 p),
        ∃ g : StrongDual 𝕜 E, (∀ x : p, g x = f x) ∧ ‖g‖ = ‖f‖) := by
  sorry
