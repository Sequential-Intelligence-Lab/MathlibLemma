import Mathlib

-- 39
lemma PreGaloisCategory.toAut_dense_range
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    DenseRange (PreGaloisCategory.toAut F G) := by
  simpa [DenseRange, PreGaloisCategory.toAut_bijective] using
    (PreGaloisCategory.toAut_bijective F G).surjective
