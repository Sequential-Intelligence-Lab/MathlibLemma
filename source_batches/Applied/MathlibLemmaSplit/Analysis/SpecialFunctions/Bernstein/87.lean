import Mathlib

-- 88. A lemma about maximal variance at `x = 1/2`
lemma variance_max_at_half
    (n : ℕ) (hn : n ≠ 0) :
    ∀ x : I,
      (∑ k : Fin (n+1), (x - k/ₙ : ℝ) ^ 2 * bernstein n k x) ≤
      (∑ k : Fin (n+1),
        ((1/2 : ℝ) - k/ₙ : ℝ) ^ 2 * bernstein n k ⟨(1/2 : ℝ), by
          exact ⟨by norm_num, by norm_num⟩⟩) := by
  sorry
