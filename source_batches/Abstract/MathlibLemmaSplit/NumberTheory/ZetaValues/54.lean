import Mathlib

lemma bernoulliFun_even_or_odd (k : ℕ) :
    (∀ x, bernoulliFun k (-x) = bernoulliFun k x) ∨
      (∀ x, bernoulliFun k (-x) = - bernoulliFun k x) := by
  sorry
