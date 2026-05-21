import Mathlib

-- 20. An inequality relating variance of Bernstein kernel and quadratic function
lemma bernstein_variance_le_quadratic
    (n : ℕ) (hn : n ≠ 0) (x : I) :
    (∑ k : Fin (n + 1), (x - k/ₙ : ℝ) ^ 2 * bernstein n k x) ≤ 1 / (4 * n) := by
  sorry
