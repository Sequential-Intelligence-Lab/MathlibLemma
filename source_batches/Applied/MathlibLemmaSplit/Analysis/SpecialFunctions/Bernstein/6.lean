import Mathlib

-- 7. Bernstein approximation preserves convexity for real-valued functions
lemma bernsteinApproximation_convex
    (f : C(I, ℝ)) (hf : Convex ℝ (Set.image f Set.univ)) :
    ∀ᶠ n in Filter.atTop, Convex ℝ (Set.image (bernsteinApproximation n f) Set.univ) := by
  sorry
