import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 40. Free representation is free as a module over group algebra
lemma Representation.free_module_rank
    (k G α : Type*) [CommRing k] [Monoid G] :
    Module.Free (MonoidAlgebra k G) (Representation.free k G α).asModule := by
  sorry
