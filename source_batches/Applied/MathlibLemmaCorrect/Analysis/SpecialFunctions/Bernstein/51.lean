import Mathlib

-- 52. Tightness of Bernstein distributions as `n → ∞`
lemma bernstein_tight
    (x : I) :
    ∀ ε > 0, ∃ N, ∀ n ≥ N,
      (∑ k : Fin (n+1),
        (if dist (k/ₙ : I) x ≥ ε then bernstein n k x else 0)) ≤ ε := by
  sorry
