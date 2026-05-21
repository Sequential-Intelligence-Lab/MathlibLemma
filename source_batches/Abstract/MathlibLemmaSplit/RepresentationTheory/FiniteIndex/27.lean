import Mathlib

-- 28. `coindResAdjunction` unit is an isomorphism for index-one subgroups.
lemma coindResAdjunction_unit_isIso_of_index_one
    {k G : Type*} [CommRing k] [Group G]
    (S : Subgroup G) [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (h : index S = 1) :
    ∀ A : Rep k S, IsIso ((Rep.coindResAdjunction k S).unit.app A) := by
  sorry
