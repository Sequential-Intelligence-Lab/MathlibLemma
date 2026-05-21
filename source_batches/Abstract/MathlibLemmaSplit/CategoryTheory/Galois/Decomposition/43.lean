import Mathlib

/-- A morphism of Galois categories that is compatible with fiber functors is an equivalence
if it induces an equivalence of the Galois groups. -/
lemma functor_equivalence_of_galois_groups_iso
    {C D : Type u} [Category C] [Category D]
    [PreGaloisCategory.GaloisCategory C]
    [PreGaloisCategory.GaloisCategory D]
    (F : C ⥤ D)
    (φC : C ⥤ FintypeCat) (φD : D ⥤ FintypeCat)
    [PreGaloisCategory.FiberFunctor φC]
    [PreGaloisCategory.FiberFunctor φD]
    (η : φC ≅ F ⋙ φD)
    (G₁ G₂ : Type v) [Group G₁] [Group G₂]
    (hG : G₁ ≃* G₂) :
    CategoryTheory.IsEquivalence F := by
  sorry
