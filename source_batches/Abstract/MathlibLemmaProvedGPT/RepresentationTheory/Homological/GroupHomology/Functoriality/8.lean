import Mathlib

universe u

lemma groupHomology.chainsMap_zero_right
    {k G : Type u} [CommRing k] [Group G]
    (A B : Rep k G) :
    groupHomology.chainsMap (MonoidHom.id G) (0 : A ⟶ B) = 0 := by
  -- This follows from the general lemma stating that `chainsMap` is
  -- zero when the representation morphism is zero.
  simpa using
    groupHomology.chainsMap_zero (MonoidHom.id G) (A := A) (B := B)