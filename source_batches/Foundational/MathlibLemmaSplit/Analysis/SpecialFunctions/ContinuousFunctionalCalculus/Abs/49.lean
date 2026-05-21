import Mathlib

lemma CFC.abs_pow_two_eq_pow_star_mul_self
    {A} [NonUnitalRing A] [StarRing A] (a : A) (n : ℕ) :
    CFC.abs (a ^ n) ^ (2 : ℕ) = star (a ^ n) * (a ^ n) := by
  sorry
