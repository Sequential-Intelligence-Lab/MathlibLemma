import Mathlib

lemma CFC.abs_commute_left {A} [NonUnitalRing A] [StarRing A]
    {a b : A} (h : Commute a b) :
    Commute (CFC.abs a) (CFC.abs b) := by
  sorry
