import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 59. Continuity of representation on topological vector space
lemma Representation.continuous_of_finite
    {k G V : Type*} [TopologicalSpace G] [Group G]
    [CommSemiring k] [AddCommMonoid V] [Module k V] [TopologicalSpace V]
    (ρ : Representation k G V)
    (hG : Fintype G) :
    Continuous fun g : G => ρ g := by
  sorry
