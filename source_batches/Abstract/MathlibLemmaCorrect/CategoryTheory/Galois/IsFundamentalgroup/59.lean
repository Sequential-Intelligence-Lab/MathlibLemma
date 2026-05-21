import Mathlib

-- 60
lemma PreGaloisCategory.IsFundamentalGroup.pretransitive_connected_object'
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) [IsConnected X] :
    MulAction.IsPretransitive G (F.obj X) := by
  infer_instance
