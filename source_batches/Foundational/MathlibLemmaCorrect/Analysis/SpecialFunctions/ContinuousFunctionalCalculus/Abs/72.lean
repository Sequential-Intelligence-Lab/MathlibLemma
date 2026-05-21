import Mathlib

lemma CFC.abs_map_involutive
    {A} [NonUnitalRing A] [StarRing A] :
    Function.Involutive (CFC.abs : A → A) → False := by
  sorry
