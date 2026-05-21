import Mathlib

-- 90
lemma PreGaloisCategory.IsFundamentalGroup.toAutMulEquiv_surjective'
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Function.Surjective (PreGaloisCategory.toAutMulEquiv F G) := by
  intro t
  refine ⟨(PreGaloisCategory.toAutMulEquiv F G).symm t, ?_⟩
  simp
