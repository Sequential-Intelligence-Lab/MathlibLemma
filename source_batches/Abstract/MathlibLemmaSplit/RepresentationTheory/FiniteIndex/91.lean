import Mathlib

-- 92. Kernel of induction map for trivial representation is zero.
lemma ker_ind_trivial
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} :
    (Rep.indFunctor k S.subtype).map
      (0 : Rep.trivial k S ⟶ Rep.trivial k S) = 0 := by
  sorry
