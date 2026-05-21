import Mathlib

lemma CFC.abs_commute_right {A} [NonUnitalRing A] [StarRing A]
    {a b : A} (h : Commute a b) :
    Commute a (CFC.abs b) := by
  sorry
