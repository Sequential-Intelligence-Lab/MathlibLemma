import Mathlib

lemma CFC.abs_mul_commute_abs
    {A} [NonUnitalRing A] [StarRing A]
    (a b : A) (h : Commute a b) :
    CFC.abs (a * b) = CFC.abs (b * a) := by
  sorry
