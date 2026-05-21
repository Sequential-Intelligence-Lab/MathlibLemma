import Mathlib

-- 12
lemma PreGaloisCategory.toAutHomeo_isometry
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    [PseudoMetricSpace G] [PseudoMetricSpace (Aut F)]
    (hG : ∀ g, dist g 1 = 0 → g = 1)
    (hAut : ∀ t : Aut F, dist t 1 = 0 → t = 1) :
    Isometry (PreGaloisCategory.toAutHomeo F G) := by
  sorry
