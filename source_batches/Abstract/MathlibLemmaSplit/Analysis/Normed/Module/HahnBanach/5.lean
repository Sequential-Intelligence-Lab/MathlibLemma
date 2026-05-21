import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 6. Restriction of a dual vector to a closed submodule preserves norm iff ker included
lemma StrongDual.restrict_eq_norm_iff {𝕜 E : Type*} [RCLike 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (hp : p.IsClosed)
    (f : StrongDual 𝕜 E) :
    ‖f.restrict p‖ = ‖f‖ ↔ p ⊓ f.ker = ⊥ := by
  sorry
