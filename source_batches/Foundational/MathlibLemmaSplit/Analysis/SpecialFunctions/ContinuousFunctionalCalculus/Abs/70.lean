import Mathlib

lemma CFC.abs_mul_star_eq
    {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs (a * star a) = CFC.abs (star a * a) := by
  sorry
