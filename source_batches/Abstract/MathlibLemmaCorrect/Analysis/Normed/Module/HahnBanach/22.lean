import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 23. Dual vector achieving supremum over compact convex set
lemma exists_strongDual_attains_sup_on_compact_convex {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (K : Set E) (hKc : IsCompact K) (hKconv : Convex 𝕜 K) [Nonempty K] :
    ∀ f : StrongDual 𝕜 E, ∃ x ∈ K, ∀ y ∈ K, ‖f y‖ ≤ ‖f x‖ := by
  sorry
