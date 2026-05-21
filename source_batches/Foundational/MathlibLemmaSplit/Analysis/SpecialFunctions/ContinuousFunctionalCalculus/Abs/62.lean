import Mathlib

lemma CFC.abs_eq_sqrt_star_mul_self
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] (a : A) :
    CFC.abs a = CFC.sqrt (star a * a) := by
  sorry
