import Mathlib

-- 36
lemma PreGaloisCategory.toAutMulEquiv_inv_map
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (g : G) :
    PreGaloisCategory.toAutMulEquiv F G g⁻¹ =
      (PreGaloisCategory.toAutMulEquiv F G g)⁻¹ := by
  sorry
