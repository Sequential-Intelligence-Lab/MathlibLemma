import Mathlib

-- 86
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_isClosed_preimage
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {S : Set (Aut F)} (hS : IsClosed S) :
    IsClosed ((PreGaloisCategory.toAutHomeo F G).symm ⁻¹' S) := by
  simpa using hS.preimage (PreGaloisCategory.toAutHomeo F G).continuous_inv
