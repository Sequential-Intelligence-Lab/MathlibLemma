import Mathlib

-- 37
lemma PreGaloisCategory.toAutHomeo_continuous_inv
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Continuous (fun g : Aut F => (PreGaloisCategory.toAutHomeo F G).symm g) := by
  simpa using (PreGaloisCategory.toAutHomeo F G).continuous_inv
