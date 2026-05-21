import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 92. Existence of functional with given norm and kernel of codim one
lemma exists_dual_codim_one_kernel {𝕜 E : Type*} [IsROrC 𝕜]
    [NormedAddCommGroup E] [NormedSpace 𝕜 E] [Infinite E] (C : ℝ) (hC : 0 < C) :
    ∃ f : StrongDual 𝕜 E, ‖f‖ = C ∧ FiniteDimensional.finrank 𝕜 f.kerᗮ = 1 := by
  sorry
