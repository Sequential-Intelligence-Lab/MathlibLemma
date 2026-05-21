import Mathlib

-- 95
lemma PreGaloisCategory.IsFundamentalGroup.compactSpace_aut_of_compactSpace_G
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    CompactSpace (Aut F) := by
  infer_instance
