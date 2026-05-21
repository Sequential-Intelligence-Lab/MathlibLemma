import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 93. Dual vector separating closed subspace and vector outside it
lemma exists_dual_separating_closed_subspace {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (hp : p.IsClosed) {x : E} (hx : x ∉ p) :
    ∃ f : StrongDual 𝕜 E, p ≤ f.ker ∧ f x ≠ 0 := by
  sorry
