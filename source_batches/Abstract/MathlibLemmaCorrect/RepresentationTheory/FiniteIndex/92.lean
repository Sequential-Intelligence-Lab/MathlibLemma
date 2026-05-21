import Mathlib

-- 93. Kernel of coinduction map for trivial representation is zero.
lemma ker_coind_trivial
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    (Rep.coindFunctor k S.subtype).map
      (0 : Rep.trivial k S ⟶ Rep.trivial k S) = 0 := by
  sorry
