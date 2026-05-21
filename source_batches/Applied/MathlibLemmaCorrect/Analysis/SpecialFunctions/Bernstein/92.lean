import Mathlib

-- 93. A lemma about convergence of second moment of Bernstein distributions
lemma bernstein_second_moment_convergence
    (x : I) :
    Tendsto (fun n : ℕ =>
      ∑ k : Fin (n+1), (k/ₙ : ℝ) ^ 2 * bernstein n k x)
      atTop
      (𝓝 ((x : ℝ) ^ 2)) := by
  sorry
