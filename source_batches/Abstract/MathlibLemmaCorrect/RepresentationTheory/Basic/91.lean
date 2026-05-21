import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 92. Hom space of representations as invariants of linHom
lemma Representation.intertwiner_as_fixedSubmodule
    {k G V W : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    (ρV : Representation k G V)
    (ρW : Representation k G W) :
    True := by
  sorry
