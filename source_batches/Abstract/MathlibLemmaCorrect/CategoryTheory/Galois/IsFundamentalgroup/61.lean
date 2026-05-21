import Mathlib

-- 62
lemma PreGaloisCategory.IsFundamentalGroup.orbit_stabilizer_card_fiber_galois
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G] [Fintype G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) [IsGalois X] (x : F.obj X) :
    Fintype.card G =
      Fintype.card (MulAction.orbit G x) *
        Fintype.card (MulAction.stabilizer G x) := by
  sorry
