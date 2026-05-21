import Mathlib

-- 3
lemma PreGaloisCategory.toAut_congr
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G H : Type*) [Group G] [Group H]
    [∀ X, MulAction G (F.obj X)] [∀ X, MulAction H (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    [PreGaloisCategory.IsNaturalSMul F H]
    (φ : G ≃* H)
    (hcompat : ∀ (g : G) (X : C) (x : F.obj X),
      (φ g) • x = g • x) :
    (PreGaloisCategory.toAut F H) ∘ φ = PreGaloisCategory.toAut F G := by
  funext g
  ext X x
  specialize hcompat g X x
  simp [PreGaloisCategory.toAut_hom_app_apply] at hcompat ⊢
  sorry
