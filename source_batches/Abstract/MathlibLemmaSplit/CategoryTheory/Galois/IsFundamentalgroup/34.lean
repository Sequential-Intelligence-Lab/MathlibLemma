import Mathlib

-- 35
lemma PreGaloisCategory.toAutMulEquiv_map_mul
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (g h : G) :
    PreGaloisCategory.toAutMulEquiv F G (g * h) =
      PreGaloisCategory.toAutMulEquiv F G g *
        PreGaloisCategory.toAutMulEquiv F G h := by
  sorry
