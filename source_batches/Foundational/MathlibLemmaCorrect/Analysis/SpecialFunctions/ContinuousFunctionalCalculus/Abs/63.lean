import Mathlib

lemma CFC.abs_le_abs_of_star_mul_self_le
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    {a b : A} (h : ‖star a * a‖ ≤ ‖star b * b‖) :
    ‖CFC.abs a‖ ≤ ‖CFC.abs b‖ := by
  sorry
