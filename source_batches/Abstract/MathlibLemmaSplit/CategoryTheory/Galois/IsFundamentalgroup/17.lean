import Mathlib

-- 18
lemma PreGaloisCategory.toAut_image_isCompact
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    IsCompact (Set.range (PreGaloisCategory.toAut F G)) := by
  sorry
