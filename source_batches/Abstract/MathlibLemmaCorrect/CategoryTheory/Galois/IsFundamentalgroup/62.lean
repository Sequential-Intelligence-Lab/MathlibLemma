import Mathlib

-- 63
lemma PreGaloisCategory.IsFundamentalGroup.isClosed_aut_subgroup_stabilizer
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (X : C) (x : F.obj X) :
    IsClosed { t : Aut F | t.hom.app X x = x } := by
  sorry
