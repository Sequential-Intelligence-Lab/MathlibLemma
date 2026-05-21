import Mathlib

-- 33. A lemma showing convexity of `S` defined as `{k | dist (k/n) x < δ}`
lemma bernstein_index_set_convex
    (n : ℕ) (x : I) (δ : ℝ) :
    Convex ℝ {k : Fin (n+1) | dist (k/ₙ : I) x < δ} := by
  sorry
