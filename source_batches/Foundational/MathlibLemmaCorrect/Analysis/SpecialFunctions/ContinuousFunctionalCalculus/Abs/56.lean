import Mathlib

lemma CFC.abs_eq_zero_of_star_mul_self_eq_zero
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) (h : star a * a = 0) :
    CFC.abs a = 0 := by
  sorry
