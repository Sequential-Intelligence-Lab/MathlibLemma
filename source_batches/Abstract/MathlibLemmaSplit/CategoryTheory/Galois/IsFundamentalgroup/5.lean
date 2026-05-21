import Mathlib

-- 6
lemma PreGaloisCategory.toAut_apply_mul
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (g h : G) (X : C) (x : F.obj X) :
    (PreGaloisCategory.toAut F G (g * h)).hom.app X x =
      (PreGaloisCategory.toAut F G g).hom.app X
        ((PreGaloisCategory.toAut F G h).hom.app X x) := by
  sorry
