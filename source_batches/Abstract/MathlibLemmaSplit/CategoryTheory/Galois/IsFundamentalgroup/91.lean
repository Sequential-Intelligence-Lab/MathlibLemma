import Mathlib

-- 92
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_injective'
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Function.Injective (PreGaloisCategory.toAutHomeo F G) := by
  intro g h hgh
  have := congrArg (fun x => (PreGaloisCategory.toAutHomeo F G).symm x) hgh
  simpa using this
