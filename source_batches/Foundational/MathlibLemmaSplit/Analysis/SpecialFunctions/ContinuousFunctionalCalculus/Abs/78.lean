import Mathlib

lemma CFC.abs_idempotent
    {A} [NonUnitalRing A] [StarRing A] (a : A) :
    CFC.abs (CFC.abs a) = CFC.abs a := by
  sorry
