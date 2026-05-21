import Mathlib

lemma CFC.abs_pow_eq_star_mul_self_pow
    {A} [NonUnitalRing A] [StarRing A] (a : A) (n : ℕ) :
    CFC.abs a ^ (2 * n) = (star a * a) ^ n := by
  sorry
