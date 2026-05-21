import Mathlib

-- 98. `indCoindNatIso` is compatible with composition with any endofunctor on `Rep k G`.
lemma indCoindNatIso_whiskerRight
    {k G : Type*} [CommRing k] [Group G]
    (S : Subgroup G) (F : Rep k G ⥤ Rep k G) :
    (Rep.indFunctor k S.subtype ⋙ F) ≅
      (Rep.coindFunctor k S.subtype ⋙ F) := by
  sorry
