import Mathlib

-- 67. `indToCoind` is an isomorphism if and only if `coindToInd` is.
lemma isIso_indToCoind_iff_isIso_coindToInd
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    IsIso (Rep.indToCoind A) ↔ IsIso (Rep.coindToInd A) := by
  sorry
