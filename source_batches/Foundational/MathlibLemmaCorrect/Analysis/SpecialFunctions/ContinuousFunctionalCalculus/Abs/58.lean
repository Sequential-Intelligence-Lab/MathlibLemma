import Mathlib

lemma CFC.abs_star_mul_self_le_abs_mul_abs
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a : A) :
    ‖star a * a‖ ≤ ‖CFC.abs a * CFC.abs a‖ := by
  sorry
