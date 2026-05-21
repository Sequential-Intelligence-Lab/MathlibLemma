import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 74. Smash product of two representations (monoidal)
lemma Representation.tprod_assoc
    {k G V W U : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    [AddCommMonoid W] [Module k W]
    [AddCommMonoid U] [Module k U]
    (ρV : Representation k G V)
    (ρW : Representation k G W)
    (ρU : Representation k G U) :
    True := by
  sorry
