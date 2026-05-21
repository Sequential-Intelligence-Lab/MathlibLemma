import Mathlib

-- 38. Coinduced representation of zero representation is zero.
lemma coind_zero_rep
    {k G : Type*} [CommRing k] [Group G] {S : Subgroup G}
    (h : (⊥ : Rep k S)) :
    (Rep.coindFunctor k S.subtype).obj h ≅ ⊥ := by
  sorry
