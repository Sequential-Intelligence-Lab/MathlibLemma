import Mathlib

-- 48
lemma PreGaloisCategory.toAutHomeo_closed_of_closed
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {S : Set G} (hS : IsClosed S) :
    IsClosed ((PreGaloisCategory.toAutHomeo F G) '' S) := by
  sorry
