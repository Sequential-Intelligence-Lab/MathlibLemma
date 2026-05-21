import Mathlib

theorem taylorWithinEval_comp
    (f : ℝ → ℝ) (g : ℝ → E) (n : ℕ) (s : Set ℝ) (x₀ x : ℝ)
    (hf : ContDiffOn ℝ n f s)
    (hg : ContDiffOn ℝ n g (f '' s)) :
    taylorWithinEval (fun y => g (f y)) n s x₀ x =
      ∑ k in Finset.range (n + 1),
        ((x - x₀) ^ k *
          ∑ p in Finset.antidiagonal k, ?m_2) := by
  sorry
