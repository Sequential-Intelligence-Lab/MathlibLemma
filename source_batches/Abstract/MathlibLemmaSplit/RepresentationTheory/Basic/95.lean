import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 96. Intersection of all subrepresentations containing a vector is minimal subrepresentation
lemma Representation.minimal_subrepresentation_generated
    {k G V : Type*} [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (v : V) :
    True := by
  sorry
