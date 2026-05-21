import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 73. Fixed points of normal subgroup form a subrepresentation of quotient
lemma Representation.fixedSubmodule_factor_through_quotient
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (S : Subgroup G) [S.Normal] :
    True := by
  sorry
