import Mathlib

-- 19
lemma PreGaloisCategory.IsFundamentalGroup.totallyDisconnected_aut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    [TotallyDisconnectedSpace G] :
    TotallyDisconnectedSpace (Aut F) := by
  sorry
