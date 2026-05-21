import Mathlib

-- 45. `indCoindIso` commutes with restriction to a further subgroup.
lemma indCoindIso_res_comm
    {k G : Type*} [CommRing k] [Group G]
    {S T : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    [DecidableRel (QuotientGroup.rightRel T)] [S.FiniteIndex] [T.FiniteIndex]
    (hTS : T ≤ S) (A : Rep k S) :
    ((Action.res k T.subtype).map (Rep.indCoindIso A).hom) =
      (Rep.indCoindIso ((Action.restrictHom k hTS).obj A)).hom := by
  sorry
