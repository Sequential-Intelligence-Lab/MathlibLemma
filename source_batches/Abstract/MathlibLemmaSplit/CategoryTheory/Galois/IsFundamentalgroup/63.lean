import Mathlib

-- 64
lemma PreGaloisCategory.IsFundamentalGroup.aut_stabilizer_open
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (X : C) (x : F.obj X) :
    IsOpen { t : Aut F | t.hom.app X x = x } := by
  sorry
