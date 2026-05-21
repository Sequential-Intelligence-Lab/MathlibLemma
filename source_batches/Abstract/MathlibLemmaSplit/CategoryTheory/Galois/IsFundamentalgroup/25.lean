import Mathlib

-- 26
lemma PreGaloisCategory.IsFundamentalGroup.stabilizer_coe_preimage_aut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) (x : F.obj X) :
    MulAction.stabilizer G x =
      { g : G | (PreGaloisCategory.toAut F G g).hom.app X x = x } := by
  ext g
  simp [PreGaloisCategory.toAut_hom_app_apply, MulAction.mem_stabilizer_iff]
