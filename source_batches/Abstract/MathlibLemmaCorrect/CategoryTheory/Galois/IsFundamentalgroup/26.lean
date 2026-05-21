import Mathlib

-- 27
lemma PreGaloisCategory.IsFundamentalGroup.connected_component_singleton_aut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    ConnectedComponent (1 : Aut F) = {1} := by
  sorry
