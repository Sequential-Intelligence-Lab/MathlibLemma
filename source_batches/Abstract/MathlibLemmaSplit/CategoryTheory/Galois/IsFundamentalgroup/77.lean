import Mathlib

-- 78
lemma PreGaloisCategory.IsFundamentalGroup.aut_compact_t2_totdisc_profinite
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F] :
    CompactSpace (Aut F) ∧ T2Space (Aut F) ∧ TotallyDisconnectedSpace (Aut F) := by
  sorry
