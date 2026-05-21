import Mathlib

-- 66. Equality of images of `indToCoind` and `coindToInd` under finite index.
lemma range_indToCoind_eq_range_coindToInd
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    (Rep.indToCoind A).range =
      (Rep.coindToInd A).range := by
  sorry
