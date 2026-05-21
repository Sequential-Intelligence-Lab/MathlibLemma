import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 61. Existence of dual with prescribed kernel and norm bound
lemma exists_dual_with_kernel_and_norm {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    (p : Submodule 𝕜 E) (hp : p ≠ ⊤) (C : ℝ) (hC : 0 < C) :
    ∃ f : StrongDual 𝕜 E, p ≤ f.ker ∧ ‖f‖ = C := by
  sorry
