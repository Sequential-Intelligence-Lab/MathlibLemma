import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 100. Extension of dual functional from finite set with norm control
lemma exists_dual_on_finite_set_norm_control {𝕜 E : Type*} [IsROrC 𝕜]
    [SeminormedAddCommGroup E] [NormedSpace 𝕜 E]
    (s : Finset E) (g : s → 𝕜) (C : ℝ) (hC : 0 ≤ C)
    (hbound : ∀ x : s, ‖g x‖ ≤ C * ‖(x : E)‖) :
    ∃ f : StrongDual 𝕜 E, (∀ x : s, f x = g x) ∧ ‖f‖ ≤ C := by
  sorry
