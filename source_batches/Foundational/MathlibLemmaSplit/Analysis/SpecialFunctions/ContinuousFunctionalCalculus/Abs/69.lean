import Mathlib

lemma CFC.abs_star_mul_eq
    {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs (star a * a) = CFC.abs (a * star a) := by
  sorry
