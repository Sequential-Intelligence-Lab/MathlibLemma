import Mathlib

-- 96
lemma PreGaloisCategory.IsFundamentalGroup.compactSpace_G_of_compactSpace_aut
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace (Aut F)]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    CompactSpace G := by
  have := (PreGaloisCategory.toAutHomeo F G).compact_iff.mp
  sorry
