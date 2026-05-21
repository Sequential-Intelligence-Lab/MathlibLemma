import Mathlib

-- 80
lemma PreGaloisCategory.IsFundamentalGroup.toAut_monotone_subgroup
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {H₁ H₂ : Subgroup G} (h : H₁ ≤ H₂) :
    (Subgroup.map (PreGaloisCategory.toAut F G) H₁) ≤
      (Subgroup.map (PreGaloisCategory.toAut F G) H₂) := by
  intro t ht
  rcases ht with ⟨g, hgH₁, rfl⟩
  exact ⟨g, h hgH₁, rfl⟩
