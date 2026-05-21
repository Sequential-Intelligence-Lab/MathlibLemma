import Mathlib

-- 21
lemma PreGaloisCategory.toAut_mul_equiv_ker_eq_bot
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    (PreGaloisCategory.toAut F G).ker = ⊥ := by
  sorry
