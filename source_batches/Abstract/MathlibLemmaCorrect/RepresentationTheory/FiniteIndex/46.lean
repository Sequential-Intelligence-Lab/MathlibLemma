import Mathlib

-- 47. Coherence of `indCoindIso` with composition of adjunctions.
lemma indCoindIso_adjunction_coherence
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex] :
    ((Rep.indCoindNatIso k S).hom.app _) ≫
      ((Rep.resCoindAdjunction k S.subtype).counit.app _) =
    ((Rep.resIndAdjunction k S).counit.app _) := by
  sorry
