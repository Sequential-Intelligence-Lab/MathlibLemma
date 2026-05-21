import Mathlib

-- 17
lemma PreGaloisCategory.toAut_closed_embedding
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    ClosedEmbedding (PreGaloisCategory.toAut F G) := by
  sorry
