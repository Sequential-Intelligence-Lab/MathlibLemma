import Mathlib

-- 45
lemma PreGaloisCategory.IsFundamentalGroup.openNeighborhood_basis_stabilizers'
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G]
    [FiberFunctor F] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    (𝓝 (1 : G)).HasBasis
      (fun S : Σ X : C, F.obj X => True)
      (fun S => MulAction.stabilizer G S.2) := by
  sorry
