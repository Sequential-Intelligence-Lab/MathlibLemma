import Mathlib

lemma bernoulliFun_deriv_sign (k : ℕ) (hk : 2 ≤ k) :
    ∀ᶠ x in Filter.atTop, deriv (bernoulliFun k) x > 0 := by
  sorry
