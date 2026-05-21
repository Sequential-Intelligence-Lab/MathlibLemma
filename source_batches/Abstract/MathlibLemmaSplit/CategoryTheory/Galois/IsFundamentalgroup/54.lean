import Mathlib

-- 55
lemma PreGaloisCategory.isFundamentalGroup_of_equiv
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    {G H : Type*} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H]
    [IsTopologicalGroup G] [IsTopologicalGroup H]
    [CompactSpace G] [CompactSpace H]
    [FiberFunctor F]
    [∀ X, MulAction G (F.obj X)]
    [∀ X, MulAction H (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (φ : G ≃ₜ H)
    (hcompat : ∀ (g : G) (X : C) (x : F.obj X),
      φ g • x = g • x) :
    PreGaloisCategory.IsFundamentalGroup F H := by
  sorry
