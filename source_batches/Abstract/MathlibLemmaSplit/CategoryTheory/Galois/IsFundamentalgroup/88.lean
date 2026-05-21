import Mathlib

-- 89
lemma PreGaloisCategory.IsFundamentalGroup.toAutMulEquiv_injective'
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Function.Injective (PreGaloisCategory.toAutMulEquiv F G) := by
  intro g h hgh
  have := congrArg (fun x => (PreGaloisCategory.toAutMulEquiv F G).symm x) hgh
  simpa using this
