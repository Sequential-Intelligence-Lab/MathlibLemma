import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 71. Compatibility of restrictSubgroup with subtype map
lemma Representation.restrictSubgroup_apply
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (H : Subgroup G) (h : H) :
    (Representation.restrictSubgroup ρ H) h = ρ h := by
  sorry
