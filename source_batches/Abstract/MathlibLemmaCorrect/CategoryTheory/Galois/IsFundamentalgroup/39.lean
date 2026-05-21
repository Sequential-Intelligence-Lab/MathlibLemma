import Mathlib

-- 40
lemma PreGaloisCategory.IsFundamentalGroup.smul_eq_iff_aut_eq
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {g h : G} :
    g = h ↔ PreGaloisCategory.toAut F G g = PreGaloisCategory.toAut F G h := by
  constructor
  · intro hgh; simpa [hgh]
  · intro hgh; exact
      PreGaloisCategory.IsFundamentalGroup.non_trivial (F := F) (G := G) (g := g * h⁻¹)
        (by intro X x; sorry)
