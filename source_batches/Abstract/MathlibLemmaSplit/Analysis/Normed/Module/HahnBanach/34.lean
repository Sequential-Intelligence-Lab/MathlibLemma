import Mathlib


/-! ### Brainstormed additional lemmas related to Hahn–Banach, duals, and complements -/
-- 35. StrongDual of ℝ^n is ℝ^n (RCLike ℝ) as isometry
lemma StrongDual.finPi_real_equiv {n : Type*} [Fintype n] :
    StrongDual ℝ (n → ℝ) ≃ₗᵢ[ℝ] (n → ℝ) := by
  sorry
