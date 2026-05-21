import Mathlib

lemma CFC.abs_pow_odd
    {A} [NonUnitalRing A] [StarRing A] (a : A) (n : ℕ) :
    CFC.abs (a ^ (2 * n + 1)) = CFC.abs (a ^ (2 * n) * a) := by
  sorry
