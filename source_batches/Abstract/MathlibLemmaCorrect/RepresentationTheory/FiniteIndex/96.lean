import Mathlib

-- 97. `indCoindNatIso` is compatible with composition with any endofunctor on `Rep k S`.
lemma indCoindNatIso_whiskerLeft
    {k G : Type*} [CommRing k] [Group G]
    (S : Subgroup G) (F : Rep k S ⥤ Rep k S) :
    (F ⋙ Rep.indFunctor k S.subtype) ≅
      (F ⋙ Rep.coindFunctor k S.subtype) := by
  sorry
