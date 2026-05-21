import Mathlib

-- 84
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_image_compact
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (K : Set G) (hK : IsCompact K) :
    IsCompact ((PreGaloisCategory.toAutHomeo F G) '' K) := by
  simpa using hK.image (PreGaloisCategory.toAutHomeo F G).continuous
