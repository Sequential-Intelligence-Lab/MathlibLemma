import Mathlib

-- 88
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_isometry_of_uniform
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [UniformSpace G] [UniformGroup G] [CompactSpace G]
    [UniformSpace (Aut F)] [UniformGroup (Aut F)]
    [∀ X, MulAction G (F.obj X)]
    [TopologicalSpace G] [IsTopologicalGroup G]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Isometry (PreGaloisCategory.toAutHomeo F G) := by
  sorry
