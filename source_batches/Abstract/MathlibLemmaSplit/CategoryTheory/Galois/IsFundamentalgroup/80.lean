import Mathlib

-- 81
lemma PreGaloisCategory.IsFundamentalGroup.toAut_eq_iff_on_generators
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {g h : G}
    (S : Set C)
    (hgen : ∀ X : C, ∃ (Y ∈ S) (f : Y ⟶ X), True)
    (hEq : ∀ (X ∈ S) (x : F.obj X),
      g • x = h • x) :
    g = h := by
  sorry
