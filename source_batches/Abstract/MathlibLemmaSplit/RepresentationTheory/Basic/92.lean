import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 93. ofModule of asModule of ρ is isomorphic to ρ
lemma Representation.ofModule_asModule_equiv'
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) :
    True := by
  sorry
