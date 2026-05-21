import Mathlib

-- 23
lemma PreGaloisCategory.toAut_continuous_restrict
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [∀ X, ContinuousSMul G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (H : Subgroup G) :
    Continuous fun g : H ↦ PreGaloisCategory.toAut F G g := by
  sorry
