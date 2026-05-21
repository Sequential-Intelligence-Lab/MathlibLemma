import Mathlib

lemma CFC.abs_pow_even
    {A} [NonUnitalRing A] [StarRing A] (a : A) (n : ℕ) :
    CFC.abs (a ^ (2 * n)) = CFC.abs (a ^ n * a ^ n) := by
  sorry
