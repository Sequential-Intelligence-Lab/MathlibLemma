import Mathlib

-- 91
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_surjective'
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Function.Surjective (PreGaloisCategory.toAutHomeo F G) := by
  intro t
  refine ⟨(PreGaloisCategory.toAutHomeo F G).symm t, ?_⟩
  simp
