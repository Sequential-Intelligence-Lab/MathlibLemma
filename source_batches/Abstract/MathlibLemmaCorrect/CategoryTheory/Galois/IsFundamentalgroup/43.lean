import Mathlib

-- 44
lemma PreGaloisCategory.IsFundamentalGroup.exists_aut_sending_point
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G]
    [FiberFunctor F] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) [IsGalois X] (x y : F.obj X) :
    ∃ g : G, g • x = y := by
  haveI := PreGaloisCategory.IsFundamentalGroup.transitive_of_isGalois (F := F) (G := G) X
  simpa [MulAction.IsPretransitive] using
    (MulAction.exists_smul_eq G x y)
