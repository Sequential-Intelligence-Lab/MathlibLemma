import Mathlib

-- 70
lemma PreGaloisCategory.IsFundamentalGroup.aut_action_faithful_on_galois
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [FiberFunctor F]
    (X : C) [IsGalois X] :
    Function.Injective fun t : Aut F =>
      fun x : F.obj X => t.hom.app X x := by
  sorry
