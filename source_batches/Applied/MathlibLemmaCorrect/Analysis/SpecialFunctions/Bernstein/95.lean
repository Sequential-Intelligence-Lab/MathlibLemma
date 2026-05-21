import Mathlib

-- 96. A lemma about Jensen's inequality for Bernstein kernels
lemma bernstein_Jensen
    (φ : ℝ → ℝ) (hconv : ConvexOn ℝ (Set.Icc (0 : ℝ) 1) φ)
    (x : I) :
    φ (∑ k : Fin (n+1), (k/ₙ : ℝ) * bernstein n k x) ≤
    ∑ k : Fin (n+1), φ (k/ₙ : ℝ) * bernstein n k x := by
  sorry
