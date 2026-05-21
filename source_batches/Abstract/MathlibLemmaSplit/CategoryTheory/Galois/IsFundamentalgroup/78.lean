import Mathlib

-- 79
lemma PreGaloisCategory.IsFundamentalGroup.G_profinite_like
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [T2Space G] [TotallyDisconnectedSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    CompactSpace (Aut F) ∧ T2Space (Aut F) ∧ TotallyDisconnectedSpace (Aut F) := by
  simpa using PreGaloisCategory.IsFundamentalGroup.aut_compact_t2_totdisc_profinite
    (C := C) (F := F)
