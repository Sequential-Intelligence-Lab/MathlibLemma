import Mathlib

-- 11
lemma PreGaloisCategory.toAutMulEquiv_comp_toAut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (g : G) :
    PreGaloisCategory.toAutMulEquiv F G g = PreGaloisCategory.toAut F G g := by
  simp [PreGaloisCategory.toAutMulEquiv]
