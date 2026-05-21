import Mathlib

-- 85. `indCoindIso` is compatible with filtered colimits.
lemma indCoindIso_filtered_colimits
    {k G : Type*} [CommRing k] [Group G]
    {S : Subgroup G} [DecidableRel (QuotientGroup.rightRel S)] [S.FiniteIndex]
    {J : Type*} [Category J] [IsFiltered J]
    (F : J ⥤ Rep k S) :
    (Rep.indFunctor k S.subtype).obj (colimit F) ≅
      (Rep.coindFunctor k S.subtype).obj (colimit F) := by
  sorry
