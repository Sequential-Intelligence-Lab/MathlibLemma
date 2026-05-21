import Mathlib

-- 12. `indToCoind` is compatible with trivial representation.
lemma indToCoind_trivial
    {k G : Type*} [CommRing k] [Group G]
    (S : Subgroup G) [DecidableRel (QuotientGroup.rightRel S)] :
    Rep.indToCoind (Rep.trivial k S) =
      (LinearMap.comp _ _) := by
  sorry
