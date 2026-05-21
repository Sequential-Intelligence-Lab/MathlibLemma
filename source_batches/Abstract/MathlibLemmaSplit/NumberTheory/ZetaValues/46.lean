import Mathlib

lemma bernoulliFun_mul_sin_integral (k : ℕ) (n : ℕ) :
    ∫ x in 0..1, bernoulliFun k x * Real.sin (2*Real.pi*n*x) = 0 := by
  sorry
