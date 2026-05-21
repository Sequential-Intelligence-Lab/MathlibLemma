import Mathlib

-- 37. Induced representation of zero representation is zero.
lemma ind_zero_rep
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    (h : (⊥ : Rep k S)) :
    (Rep.indFunctor k S.subtype).obj h ≅ ⊥ := by
  sorry
