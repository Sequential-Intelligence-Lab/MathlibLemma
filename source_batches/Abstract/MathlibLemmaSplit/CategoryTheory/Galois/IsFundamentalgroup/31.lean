import Mathlib

-- 32
lemma PreGaloisCategory.IsFundamentalGroup.aut_compactSpace
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    CompactSpace (Aut F) := by
  infer_instance
