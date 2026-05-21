import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 87. Subrepresentation induced from restricting scalars
lemma Representation.restrictScalars_subrepresentation
    {k k' G V : Type*} [CommSemiring k] [CommSemiring k'] [Monoid G]
    [AddCommMonoid V] [Module k V] [Module k' V]
    [SMul k k'] [IsScalarTower k k' V]
    (ρ : Representation k' G V) :
    True := by
  sorry
