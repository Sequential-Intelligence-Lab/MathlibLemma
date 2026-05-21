import Mathlib

-- 66
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_subgroup_stabilizer_image
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) (x : F.obj X) :
    (PreGaloisCategory.toAutHomeo F G) ''
      (MulAction.stabilizer G x : Set G) =
      { t : Aut F | t.hom.app X x = x } := by
  sorry
