import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 83. StrongDual separates compact disjoint convex sets uniformly
lemma exists_dual_uniformly_separating_compact_convex {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (K L : Set E) (hK : IsCompact K) (hL : IsCompact L)
    (hconvK : Convex 𝕜 K) (hconvL : Convex 𝕜 L) (hdis : Disjoint K L) :
    ∃ f : StrongDual 𝕜 E, ∃ δ > 0,
      ∀ x ∈ K, ∀ y ∈ L, re (f y) - re (f x) ≥ δ := by
  sorry
