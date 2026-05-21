import Mathlib

-- 97. A lemma about moment generating function of Bernstein distribution
lemma bernstein_mgf
    (t : ℝ) (n : ℕ) (x : I) :
    (∑ k : Fin (n+1), Real.exp (t * (k/ₙ : ℝ)) * bernstein n k x) =
      (x * Real.exp (t) + (1 - x)) ^ n := by
  sorry
