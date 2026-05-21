import Mathlib

-- 14
lemma PreGaloisCategory.toAutHomeo_symm_apply
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (t : Aut F) :
    PreGaloisCategory.toAutHomeo F G
      (PreGaloisCategory.toAutHomeo F G).symm t = t := by
  sorry
