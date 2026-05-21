import Mathlib

-- 51
lemma PreGaloisCategory.IsFundamentalGroup.closedSubgroups_equiv
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Nonempty
      ((ClosedSubgroup G) ≃ (ClosedSubgroup (Aut F))) := by
  sorry
