import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 92. Lipschitz regularity of solution operator to linear ODE with parameter
lemma lipschitz_solution_linear_ODE
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E]
    (A : ℝ → E →L[ℝ] E)
    (hA : ∀ t, ‖A t‖ ≤ 1) :
    ∃ C : ℝ≥0, LipschitzWith C
      (fun (ic : E) => Classical.choice sorry) := by
  sorry
