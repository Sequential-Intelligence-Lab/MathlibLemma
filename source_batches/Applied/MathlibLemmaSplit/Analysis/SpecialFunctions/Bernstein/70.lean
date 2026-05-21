import Mathlib

-- 71. A lemma about bounding Bernstein approximation using modulus of continuity sup
lemma bernsteinApproximation_uniform_bound_modulus
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : C(I, E)) (ω : ℝ → ℝ)
    (hω : ∀ x y, ‖f x - f y‖ ≤ ω (dist x y)) :
    ∀ n, ‖bernsteinApproximation n f - f‖ ≤ ω (1 / √n) := by
  sorry
