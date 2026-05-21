import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 63. Dual vector approximating any bounded functional on dense subspace
lemma exists_dual_approx_on_dense {𝕜 E : Type*} [IsROrC 𝕜]
    [SeminormedAddCommGroup E] [NormedSpace 𝕜 E]
    {p : Submodule 𝕜 E} (hp : Dense (p : Set E))
    (f : StrongDual 𝕜 p) (ε : ℝ) (hε : 0 < ε) :
    ∃ g : StrongDual 𝕜 E,
      ‖g‖ ≤ ‖f‖ + ε ∧ ∀ x : p, ‖g x - f x‖ ≤ ε * ‖x‖ := by
  sorry
