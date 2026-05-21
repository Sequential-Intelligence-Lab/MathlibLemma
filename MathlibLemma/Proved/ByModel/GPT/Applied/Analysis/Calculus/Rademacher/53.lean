import Mathlib

/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 54. Lipschitz regularity of solution map of ODE with Lipschitz right-hand side
lemma lipschitz_solution_ODE
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {V : ℝ × E → E} {C : NNReal}
    (hV : LipschitzWith C V) :
    ∃ C' : NNReal, LipschitzWith C' (fun (ic : ℝ × E) => ic.2) := by
  -- We choose C' = 1; the second projection is 1-Lipschitz.
  refine ⟨1, ?_⟩
  intro x y
  -- Show `edist` on the second component is bounded by the product `edist`.
  have h₀ : edist x.2 y.2 ≤ edist x y := by
    -- Use the product edistance formula:
    -- `edist x y = max (edist x.1 y.1) (edist x.2 y.2)`.
    simpa [Prod.edist_eq] using
      (le_max_right (edist x.1 y.1) (edist x.2 y.2))
  -- Rewrite `(1 : ℝ≥0∞) * edist x y` as `edist x y`.
  simpa [one_mul] using h₀