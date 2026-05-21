import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 32. Denseness of points where Lipschitz scalar function is differentiable on arbitrary open set
lemma LipschitzWith.dense_differentiableAt_on_open
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    {C : ℝ≥0} {f : E → ℝ} (hf : LipschitzWith C f)
    {U : Set E} (hU : IsOpen U) (hUne : U.Nonempty) :
    Dense {x ∈ U | DifferentiableAt ℝ f x.1} := by
  sorry
