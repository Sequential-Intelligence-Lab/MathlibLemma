import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 99. Existence of dual functional with prescribed behavior on a finite set
lemma exists_dual_on_finite_set {𝕜 E : Type*} [IsROrC 𝕜]
    [AddGroup E] [Module 𝕜 E]
    (s : Finset E) (g : s → 𝕜) :
    ∃ f : E →ₗ[𝕜] 𝕜, ∀ x : s, f x = g x := by
  sorry
