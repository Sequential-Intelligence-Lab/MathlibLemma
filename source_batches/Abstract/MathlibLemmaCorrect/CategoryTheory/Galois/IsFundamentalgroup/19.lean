import Mathlib

-- 20
lemma PreGaloisCategory.IsFundamentalGroup.totallyDisconnected_of_aut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    [TotallyDisconnectedSpace (Aut F)] :
    TotallyDisconnectedSpace G := by
  sorry
