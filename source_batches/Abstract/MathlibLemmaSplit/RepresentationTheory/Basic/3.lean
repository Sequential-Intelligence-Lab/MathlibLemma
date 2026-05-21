import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 4. Uniqueness of `IsTrivial` instance
lemma Representation.isTrivial_subsingleton
    (k G V : Type*) [CommSemiring k] [Monoid G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) [Representation.IsTrivial k G V ρ] :
    (ρ = Representation.trivial k G V) := by
  sorry
