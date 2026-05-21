import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 18. Existence of norm-preserving extension respecting kernel containment
lemma exists_extension_norm_eq_with_ker {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (f : StrongDual 𝕜 p) (q : Submodule 𝕜 E)
    (hq : mapSubmoduleSubtype p ≤ q) :
    ∃ g : StrongDual 𝕜 E, (∀ x : p, g x = f x) ∧ ‖g‖ = ‖f‖ ∧ q ≤ g.ker := by
  sorry
