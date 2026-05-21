import Mathlib

-- 63. Compatibility of `indToCoindAux` with restriction of scalars along ring morphisms.
lemma indToCoindAux_restrictScalars
    {k k' G : Type*} [CommRing k] [CommRing k'] [Algebra k k'] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)]
    (A : Rep k S) (g : G) :
    (LinearMap.restrictScalars k (Rep.indToCoindAux (Rep.baseChange k' A) g)) =
      Rep.indToCoindAux A g := by
  sorry
