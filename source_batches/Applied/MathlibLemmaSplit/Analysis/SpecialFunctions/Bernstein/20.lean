import Mathlib

-- 21. A bound on the third moment of Bernstein distribution
lemma bernstein_third_moment_bound
    (n : ℕ) (x : I) :
    (∑ k : Fin (n + 1), |(x - k/ₙ : ℝ)| ^ 3 * bernstein n k x) ≤ 1 / (√(n+1)) := by
  sorry
