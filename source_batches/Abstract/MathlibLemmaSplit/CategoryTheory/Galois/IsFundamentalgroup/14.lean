import Mathlib

-- 15
lemma PreGaloisCategory.IsFundamentalGroup.compact_subgroup_preimage
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (H : Subgroup (Aut F)) :
    IsClosed (PreGaloisCategory.toAut F G ⁻¹' H) := by
  sorry
