import Mathlib

-- 31
lemma PreGaloisCategory.toAut_surjective_connected_of_isFundamentalGroup
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Function.Surjective (PreGaloisCategory.toAut F G) := by
  simpa [PreGaloisCategory.toAut_bijective] using
    (PreGaloisCategory.toAut_bijective F G).surjective
