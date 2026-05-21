import Mathlib

-- 65. Equality of kernels of `indToCoind` and `coindToInd` under finite index.
lemma ker_indToCoind_eq_ker_coindToInd
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    (Rep.indToCoind A).ker =
      (Rep.coindToInd A).ker := by
  sorry
