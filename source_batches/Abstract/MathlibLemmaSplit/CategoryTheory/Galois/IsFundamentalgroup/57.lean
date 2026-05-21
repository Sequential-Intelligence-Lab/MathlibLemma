import Mathlib

-- 58
lemma PreGaloisCategory.toAutHomeo_preimage_subgroup
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (H : Subgroup (Aut F)) :
    (PreGaloisCategory.toAutHomeo F G).symm ⁻¹' (H : Set (Aut F)) =
      (PreGaloisCategory.toAut F G) ⁻¹' H := by
  ext g; rfl
