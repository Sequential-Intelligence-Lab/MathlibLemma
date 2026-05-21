import Mathlib

-- 34
lemma PreGaloisCategory.toAutMulEquiv_map_one
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    PreGaloisCategory.toAutMulEquiv F G 1 = 1 := by
  sorry
