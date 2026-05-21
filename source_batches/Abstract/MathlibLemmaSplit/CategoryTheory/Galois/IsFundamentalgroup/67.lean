import Mathlib

-- 68
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_subgroup_stabilizer_preimage_aut
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) (x : F.obj X) :
    (PreGaloisCategory.toAutHomeo F G) ⁻¹'
      { t : Aut F | t.hom.app X x = x } =
      MulAction.stabilizer G x := by
  sorry
