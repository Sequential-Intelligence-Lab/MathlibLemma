import Mathlib

lemma CFC.abs_iterate
    {A} [NonUnitalRing A] [StarRing A] (a : A) (n : ℕ) :
    (Function.iterate CFC.abs n) a = CFC.abs a := by
  sorry
