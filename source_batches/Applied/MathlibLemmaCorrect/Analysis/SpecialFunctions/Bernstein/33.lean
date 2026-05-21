import Mathlib

-- 34. A bound relating sums over `Sᶜ` and variance
lemma bernstein_sum_compl_le_variance
    (n : ℕ) (x : I) (δ : ℝ) (hδ : 0 < δ) :
    (∑ k ∈ ({k : Fin (n+1) | dist (k/ₙ : I) x ≥ δ} : Finset (Fin (n+1))),
      bernstein n k x) ≤
    (∑ k : Fin (n+1), (dist (k/ₙ : I) x / δ) ^ 2 * bernstein n k x) := by
  sorry
