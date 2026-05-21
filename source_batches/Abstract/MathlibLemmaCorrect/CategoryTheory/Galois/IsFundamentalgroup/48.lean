import Mathlib

-- 49
lemma PreGaloisCategory.toAutHomeo_open_of_open
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {S : Set G} (hS : IsOpen S) :
    IsOpen ((PreGaloisCategory.toAutHomeo F G) '' S) := by
  sorry
