import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 67. subrepresentation induced by image of idempotent in group algebra
lemma Representation.subrepresentation_of_idempotent
    {k G V : Type*} [CommRing k] [Monoid G]
    [AddCommGroup V] [Module k V]
    (ρ : Representation k G V)
    (e : MonoidAlgebra k G)
    (he : e * e = e) :
    ∃ W : Submodule k V, True := by
  sorry
