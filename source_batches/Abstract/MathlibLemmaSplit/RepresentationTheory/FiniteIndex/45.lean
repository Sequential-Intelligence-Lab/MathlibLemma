import Mathlib

-- 46. Compatibility of `resIndAdjunction` and `coindResAdjunction`.
lemma resInd_coindRes_compatible
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex] :
    ((Rep.resIndAdjunction k S).comp (Rep.coindResAdjunction k S)) =
      Adjunction.id (Action.res k S.subtype) := by
  sorry
