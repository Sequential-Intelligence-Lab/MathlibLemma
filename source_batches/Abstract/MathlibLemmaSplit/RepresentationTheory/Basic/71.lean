import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 72. fixedSubmodule under restricted subgroup is larger
lemma Representation.fixedSubmodule_le_fixedSubgroup
    {k G V : Type*} [CommSemiring k] [Group G]
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (H : Subgroup G) :
    (Representation.restrictSubgroup ρ H).fixedSubmodule ≤ ρ.fixedSubmodule := by
  sorry
