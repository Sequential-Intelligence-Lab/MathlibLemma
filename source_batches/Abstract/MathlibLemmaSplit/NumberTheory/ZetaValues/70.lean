import Mathlib

lemma bernoulliFun_integral_sin_pow (k : ℕ) :
    ∫ x in 0..Real.pi, bernoulliFun k (x / (2*Real.pi)) * Real.sin x = 0 := by
  sorry
