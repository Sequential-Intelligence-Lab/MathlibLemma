import Mathlib

-- 42. Continuity of the map sending `f` to its Bernstein approximation at fixed `n`
lemma continuous_bernsteinApproximation
    {E : Type*} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E] [ContinuousSMul ℝ E]
    (n : ℕ) :
    Continuous (fun f : C(I, E) => bernsteinApproximation n f) := by
  sorry
