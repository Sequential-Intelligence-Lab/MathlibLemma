import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 85. Existence of dual vector achieving infimum over closed convex set
lemma exists_dual_achieving_inf_on_closed_convex {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (C : Set E) (hC : IsClosed C) (hconv : Convex 𝕜 C) (f : StrongDual 𝕜 E) :
    ∃ x ∈ C, ∀ y ∈ C, re (f x) ≤ re (f y) := by
  sorry
