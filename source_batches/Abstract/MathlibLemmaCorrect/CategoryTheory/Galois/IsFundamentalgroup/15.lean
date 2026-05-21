import Mathlib

-- 16
lemma PreGaloisCategory.non_trivial_of_exists_nontrivial_action
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (g : G)
    (h : ∃ (X : C) (x : F.obj X), g • x ≠ x) :
    g ≠ 1 := by
  sorry
