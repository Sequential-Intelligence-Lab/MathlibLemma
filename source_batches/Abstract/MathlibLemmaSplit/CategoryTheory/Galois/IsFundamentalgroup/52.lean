import Mathlib

-- 53
lemma PreGaloisCategory.IsFundamentalGroup.aut_discrete_topology
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    [h : T1Space (Aut F)] :
    DiscreteTopology (Aut F) := by
  sorry
