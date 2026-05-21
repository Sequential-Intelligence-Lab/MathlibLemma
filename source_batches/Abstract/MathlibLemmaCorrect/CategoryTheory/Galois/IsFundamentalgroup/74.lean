import Mathlib

-- 75
lemma PreGaloisCategory.IsFundamentalGroup.aut_compact_uniformSpace
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    [UniformSpace (Aut F)] :
    IsCompact (univ : Set (Aut F)) := by
  sorry
