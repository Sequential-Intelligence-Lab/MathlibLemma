import Mathlib

lemma CFC.abs_add_sq_le
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A]
    (a b : A) :
    ‖CFC.abs (a + b)‖^2 ≤ (‖CFC.abs a‖ + ‖CFC.abs b‖)^2 := by
  sorry
