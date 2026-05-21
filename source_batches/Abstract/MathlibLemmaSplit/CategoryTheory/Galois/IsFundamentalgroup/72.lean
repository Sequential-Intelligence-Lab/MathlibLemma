import Mathlib

-- 73
lemma PreGaloisCategory.IsFundamentalGroup.G_isClosed_singleton
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (g : G) :
    IsClosed ({g} : Set G) := by
  sorry
