import Mathlib

-- 64. `coindToInd` is compatible with restriction of scalars.
lemma coindToInd_restrictScalars
    {k k' G : Type*} [CommRing k] [CommRing k'] [Algebra k k'] [Group G]
    {S : Subgroup G} [S.FiniteIndex]
    (A : Rep k S) :
    (LinearMap.restrictScalars k (Rep.coindToInd (Rep.baseChange k' A))) =
      Rep.coindToInd A := by
  sorry
