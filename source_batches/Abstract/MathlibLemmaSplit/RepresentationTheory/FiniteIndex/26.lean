import Mathlib

-- 27. `resIndAdjunction` counit is an isomorphism for index-one subgroups.
lemma resIndAdjunction_counit_isIso_of_index_one
    {k G : Type*} [CommRing k] [Group G]
    (S : Subgroup G) [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (h : index S = 1) :
    ∀ A : Rep k S, IsIso ((Rep.resIndAdjunction k S).counit.app A) := by
  sorry
