import Mathlib

-- 46
lemma PreGaloisCategory.toAutHomeo_map_nhds_one
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Filter.map (PreGaloisCategory.toAut F G) (𝓝 (1 : G)) = 𝓝 (1 : Aut F) := by
  sorry
