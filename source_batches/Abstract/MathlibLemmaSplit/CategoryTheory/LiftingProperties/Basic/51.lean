import Mathlib


universe v u

variable {C : Type u} [Category.{v} C]

open CategoryTheory
lemma Over.HasLiftingProperty_map
    {Y Z : Over X} (i : Y ⟶ Z) (p : Y ⟶ Z)
    (F : C ⥤ C) (hF : F.obj X ≅ X) :
    HasLiftingProperty i p → HasLiftingProperty
      ((Over.map F).map i) ((Over.map F).map p) := by
  sorry

end Over

--------------------------------------------------------------------------------
-- Duality and (co)limits interactions
--------------------------------------------------------------------------------

section Limits

variable {J : Type*} [Category J]

end Factorization

--------------------------------------------------------------------------------
-- Miscellaneous lemmas and characterizations
--------------------------------------------------------------------------------

lemma HasLiftingProperty_iff_lifts_all_squares
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty i p ↔
      ∀ ⦃f : A ⟶ X⦄ ⦃g : B ⟶ Y⦄ (sq : CommSq f i p g), sq.HasLift := by
  sorry

lemma HasLiftingProperty_iff_lifts_all_squares'
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty i p ↔
      ∀ (f : A ⟶ X) (g : B ⟶ Y),
        ∀ (hfg : f ≫ p = i ≫ g),
          (CommSq.mk hfg).HasLift := by
  sorry

lemma HasLiftingProperty.respects_comp_commSq
    {A B X Y Z : C} {i : A ⟶ B} {p : X ⟶ Y} (q : Y ⟶ Z)
    [HasLiftingProperty i p] :
    HasLiftingProperty i (p ≫ q) := by
  sorry

lemma HasLiftingProperty.respects_comp_commSq_left
    {A B C' X Y : C} {i : A ⟶ B} {p : X ⟶ Y} (j : C' ⟶ A)
    [HasLiftingProperty i p] :
    HasLiftingProperty (j ≫ i) p := by
  sorry

lemma HasLiftingProperty.of_lifts_all_commSq
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y)
    (h : ∀ ⦃f : A ⟶ X⦄ ⦃g : B ⟶ Y⦄ (sq : CommSq f i p g), sq.HasLift) :
    HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.forall_lift_unique
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y)
    [HasLiftingProperty i p] :
    ∀ ⦃f : A ⟶ X⦄ ⦃g : B ⟶ Y⦄ (sq : CommSq f i p g),
      ∃! (l : A ⟶ X), sq.IsSolution l := by
  sorry

lemma HasLiftingProperty.comp_eq_of_eq
    {A B X Y : C} {i₁ i₂ : A ⟶ B} {p₁ p₂ : X ⟶ Y}
    (h₁ : i₁ = i₂) (h₂ : p₁ = p₂)
    [HasLiftingProperty i₁ p₁] :
    HasLiftingProperty i₂ p₂ := by
  sorry

lemma HasLiftingProperty.op_unop_iff
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty i p ↔
      HasLiftingProperty p.op i.op := by
  sorry
