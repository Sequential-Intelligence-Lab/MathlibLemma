import Mathlib

-- 56
lemma PreGaloisCategory.IsFundamentalGroup.eq_of_equiv_aut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    {G H : Type*} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H]
    [IsTopologicalGroup G] [IsTopologicalGroup H]
    [CompactSpace G] [CompactSpace H]
    [∀ X, MulAction G (F.obj X)]
    [∀ X, MulAction H (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    [PreGaloisCategory.IsFundamentalGroup F H] :
    Nonempty (G ≃ₜ H) := by
  simpa using
    (PreGaloisCategory.toAutHomeo F G).symm.trans
      (PreGaloisCategory.toAutHomeo F H)
