import Mathlib

-- 85. A lemma relating integral of Bernstein polynomial to beta function
lemma integral_bernstein_beta
    (n k : ℕ) :
    ∫ x in (Set.Icc (0 : ℝ) 1), (bernstein n k ⟨x.1, by exact x.property⟩ : ℝ) =
      Real.beta (k+1) (n - k + 1) := by
  sorry
