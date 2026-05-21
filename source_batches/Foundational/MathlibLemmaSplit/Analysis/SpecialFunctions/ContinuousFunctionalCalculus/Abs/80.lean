import Mathlib

lemma CFC.abs_star_mul_self_commute
    {A} [NonUnitalRing A] [StarRing A] (a : A) :
    Commute (CFC.abs a) (star a * a) := by
  sorry
