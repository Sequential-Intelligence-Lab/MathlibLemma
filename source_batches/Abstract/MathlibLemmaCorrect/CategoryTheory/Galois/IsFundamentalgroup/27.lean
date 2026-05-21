import Mathlib

-- 28
lemma PreGaloisCategory.IsFundamentalGroup.connected_component_singleton_G
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [PreGaloisCategory.IsFundamentalGroup F G] :
    ConnectedComponent (1 : G) = {1} := by
  sorry
