import Mathlib

-- 24
lemma PreGaloisCategory.IsFundamentalGroup.isClosed_stabilizer_fiber
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) (x : F.obj X) :
    IsClosed (MulAction.stabilizer G x : Set G) := by
  sorry
