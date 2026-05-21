import Mathlib

-- 35. A lemma about tail estimate in a discrete probability distribution (Bernstein-like)
lemma bernstein_tail_estimate
    (n : ℕ) (x : I) (δ : ℝ) (hδ : 0 < δ) :
    (∑ k : Fin (n+1), bernstein n k x *
      (if dist (k/ₙ : I) x ≥ δ then 1 else 0)) ≤
      (4 * (n : ℝ) * δ ^ 2)⁻¹ := by
  sorry
