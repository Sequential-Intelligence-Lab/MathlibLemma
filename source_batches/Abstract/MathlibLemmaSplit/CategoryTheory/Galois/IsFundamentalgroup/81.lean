import Mathlib

-- 82
lemma PreGaloisCategory.IsFundamentalGroup.toAut_injective_on_compact
    {C : Type*} [Category C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [FiberFunctor F]
    [∀ X, MulAction G (F.obj X)]
    (hNon : ∀ g : G, g ≠ 1 → ∃ (X : C) (x : F.obj X), g • x ≠ x) :
    Function.Injective (PreGaloisCategory.toAut F G) := by
  sorry
