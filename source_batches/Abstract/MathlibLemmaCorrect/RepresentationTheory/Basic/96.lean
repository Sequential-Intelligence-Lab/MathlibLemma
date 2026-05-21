import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 97. Left regular representation restricted to subgroup equals induced action
lemma Representation.leftRegular_restrict_subgroup
    {k G : Type*} [CommSemiring k] [Group G]
    (H : Subgroup G) :
    True := by
  sorry
