import Mathlib

-- 68. `indCoindNatIso` is unique up to unique isomorphism.
lemma indCoindNatIso_unique
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    (α β : Rep.indFunctor k S.subtype ≅ Rep.coindFunctor k S.subtype) :
    α = β := by
  sorry
