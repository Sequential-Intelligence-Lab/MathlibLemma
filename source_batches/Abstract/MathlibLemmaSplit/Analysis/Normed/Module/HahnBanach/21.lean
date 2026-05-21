import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 22. Existence of functional separating two disjoint closed convex sets
lemma exists_strongDual_separating_closed_convex {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (s t : Set E) (hs : IsClosed s) (ht : IsClosed t)
    (hconv_s : Convex 𝕜 s) (hconv_t : Convex 𝕜 t)
    (hdis : Disjoint s t) :
    ∃ f : StrongDual 𝕜 E, ∃ r : 𝕜, ∀ x ∈ s, re (f x) ≤ re r ∧ ∀ y ∈ t, re r ≤ re (f y) := by
  sorry
