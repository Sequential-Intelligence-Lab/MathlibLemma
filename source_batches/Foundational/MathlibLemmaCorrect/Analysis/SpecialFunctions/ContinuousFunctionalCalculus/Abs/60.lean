import Mathlib

lemma CFC.abs_star_mul_self_eq_abs_sq
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) :
    ‖star a * a‖ = ‖CFC.abs a‖^2 := by
  sorry
