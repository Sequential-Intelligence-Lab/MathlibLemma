import Mathlib

-- 50
lemma PreGaloisCategory.IsFundamentalGroup.compact_subgroups_correspondence
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (H : Subgroup G) [CompactSpace H] :
    ∃ K : Subgroup (Aut F), IsClosed (K : Set (Aut F)) ∧
      (PreGaloisCategory.toAut F G) ⁻¹' K = H := by
  sorry
