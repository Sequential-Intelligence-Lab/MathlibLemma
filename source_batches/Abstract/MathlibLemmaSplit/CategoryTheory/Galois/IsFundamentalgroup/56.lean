import Mathlib

-- 57
lemma PreGaloisCategory.IsFundamentalGroup.fiber_card_equal_aut_orbit_card
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) [IsGalois X]
    (x : F.obj X) :
    Fintype.card (F.obj X) = Fintype.card (MulAction.orbit G x) := by
  sorry
