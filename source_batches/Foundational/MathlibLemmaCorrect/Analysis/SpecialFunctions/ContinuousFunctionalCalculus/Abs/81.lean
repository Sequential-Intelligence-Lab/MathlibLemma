import Mathlib

lemma CFC.abs_star_mul_self_isSelfAdjoint
    {A} [NonUnitalRing A] [StarRing A] (a : A) :
    IsSelfAdjoint (CFC.abs a * CFC.abs a) := by
  sorry
