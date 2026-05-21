import Mathlib

-- 89. A lemma: variance of Bernstein distribution is bounded by 1/(4n)
lemma variance_le_one_div_four_n
    (n : ℕ) (hn : n ≠ 0) (x : I) :
    (∑ k : Fin (n+1), (x - k/ₙ : ℝ) ^ 2 * bernstein n k x) ≤ 1 / (4 * n) := by
  sorry
