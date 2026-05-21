import Mathlib

-- 52
lemma PreGaloisCategory.IsFundamentalGroup.trivial_if_fibers_trivial
    {C : Type*} [Category C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F]
    [∀ X, MulAction G (F.obj X)]
    (htriv : ∀ X : C, F.obj X ≃ PUnit) :
    (∀ g : G, g = 1) := by
  sorry
