import Mathlib

-- 77
lemma PreGaloisCategory.IsFundamentalGroup.G_hausdorff_if_aut_hausdorff
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [T2Space (Aut F)]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    T2Space G := by
  sorry
