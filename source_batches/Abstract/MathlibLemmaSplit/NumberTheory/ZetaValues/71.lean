import Mathlib

lemma bernoulliFun_integral_cos_pow (k : ℕ) :
    ∫ x in 0..Real.pi, bernoulliFun k (x / (2*Real.pi)) * Real.cos x =
      (-1)^k * (Real.pi)^k / (k+1) := by
  sorry
