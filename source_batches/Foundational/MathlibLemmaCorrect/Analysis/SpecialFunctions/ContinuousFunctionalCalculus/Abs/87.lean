import Mathlib

lemma CFC.abs_sub_le
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a b : A) :
    ‖CFC.abs (a - b)‖ ≤ ‖CFC.abs a‖ + ‖CFC.abs b‖ := by
  sorry
