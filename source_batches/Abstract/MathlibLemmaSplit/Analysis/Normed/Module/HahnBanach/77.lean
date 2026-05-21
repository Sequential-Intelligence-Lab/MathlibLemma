import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 78. Existence of dual vector maximizing linear functional on convex compact set
lemma exists_maximizer_of_dual_on_convex_compact {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (K : Set E) (hKc : IsCompact K) (hKconv : Convex 𝕜 K)
    (f : StrongDual 𝕜 E) :
    ∃ x ∈ K, ∀ y ∈ K, re (f y) ≤ re (f x) := by
  sorry
