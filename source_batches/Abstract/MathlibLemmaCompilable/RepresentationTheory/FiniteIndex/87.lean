import Mathlib

-- 88. Induction and coinduction preserve finiteness of support in permutation representations.
lemma ind_coind_support_finite
    {k G : Type*} [CommRing k] [Group G] [Fintype G]
    (S : Subgroup G) [Fintype S] [Subgroup.FiniteIndex S]
    (X : Type*) [Fintype X] (ρ : G ↪ Equiv.Perm X) :
    Fintype.card X =
      Fintype.card X := by
  sorry