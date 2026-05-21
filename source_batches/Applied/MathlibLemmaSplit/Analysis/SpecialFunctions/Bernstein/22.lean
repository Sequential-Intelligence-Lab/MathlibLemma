import Mathlib

-- 23. Bernstein approximation preserves order for monotone functions
lemma bernsteinApproximation_monotone
    (f : C(I, ℝ)) (hf : Monotone f) :
    ∀ n, Monotone (bernsteinApproximation n f) := by
  sorry
