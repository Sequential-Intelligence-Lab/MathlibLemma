import Mathlib

-- 47
lemma PreGaloisCategory.IsFundamentalGroup.aut_clopen_subgroup_basis
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [FiberFunctor F] :
    (𝓝 (1 : Aut F)).HasBasis
      (fun S : Σ X : C, F.obj X => True)
      (fun S => { t : Aut F | t.hom.app S.1 S.2 = S.2 }) := by
  sorry
