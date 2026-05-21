import Mathlib

lemma CFC.abs_le_abs_add_abs'
    {A} [NonUnitalNormedRing A] [StarRing A] [CStarRing A] (a b : A) :
    ‖CFC.abs a‖ ≤ ‖CFC.abs (a + b)‖ + ‖CFC.abs b‖ := by
  sorry
