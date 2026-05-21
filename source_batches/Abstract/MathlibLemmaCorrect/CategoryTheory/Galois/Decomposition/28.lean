import Mathlib

/-- If a morphism in a Galois category is an isomorphism on each connected component,
it is an isomorphism. -/
lemma isIso_of_isIso_on_components
    {C : Type u} [Category C] [PreGaloisCategory.GaloisCategory C]
    {X Y : C} (f : X ⟶ Y)
    (hX : ∃ (ι : Type) (g : ι → C) (iX : (j : ι) → g j ⟶ X),
      IsColimit (Cofan.mk X iX) ∧ ∀ j, IsConnected (g j))
    (hY : ∃ (ι : Type) (g : ι → C) (iY : (j : ι) → g j ⟶ Y),
      IsColimit (Cofan.mk Y iY) ∧ ∀ j, IsConnected (g j))
    (hcomp : ∀ (Z : C) (i : Z ⟶ X) [IsConnected Z],
      IsIso (i ≫ f)) :
    IsIso f := by
  sorry
