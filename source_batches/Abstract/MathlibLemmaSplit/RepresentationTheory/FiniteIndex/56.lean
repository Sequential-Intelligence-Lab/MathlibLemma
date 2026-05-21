import Mathlib

-- 57. `indCoindIso` is symmetric with respect to swapping group and opposite group.
lemma indCoindIso_op
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (A : Rep k S) :
    (Rep.indCoindIso (Rep.op A)) =
      ((Rep.indCoindIso A).op) := by
  sorry
