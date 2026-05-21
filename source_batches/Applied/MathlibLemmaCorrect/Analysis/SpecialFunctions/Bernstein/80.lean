import Mathlib

-- 81. A lemma controlling tails of Bernstein approximation via Chebyshev inequality
lemma bernstein_tail_Chebyshev
    (n : ℕ) (x : I) (δ : ℝ) (hδ : 0 < δ) :
    (∑ k : Fin (n+1),
      (if |(x - k/ₙ : ℝ)| ≥ δ then bernstein n k x else 0))
      ≤ (x * (1 - x) / (n : ℝ)) / δ ^ 2 := by
  sorry
