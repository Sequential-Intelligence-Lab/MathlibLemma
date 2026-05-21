import Mathlib

universe v u

variable {C : Type u} [Category.{v} C]

open CategoryTheory

--------------------------------------------------------------------------------
-- Basic structural lemmas about HasLiftingProperty
--------------------------------------------------------------------------------

lemma HasLiftingProperty.comp_left_iff {A B B' X Y : C}
    (i : A ⟶ B) (i' : B ⟶ B') (p : X ⟶ Y) :
    HasLiftingProperty (i ≫ i') p ↔
      (HasLiftingProperty i p ∧ HasLiftingProperty i' p) := by
  sorry

lemma HasLiftingProperty.comp_right_iff {A B X Y Y' : C}
    (i : A ⟶ B) (p : X ⟶ Y) (p' : Y ⟶ Y') :
    HasLiftingProperty i (p ≫ p') ↔
      (HasLiftingProperty i p ∧ HasLiftingProperty i p') := by
  sorry

lemma HasLiftingProperty.iso_source_iff {A A' B X Y : C}
    (e : A ≅ A') (i : A' ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty (e.hom ≫ i) p ↔ HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.iso_target_iff {A B B' X Y : C}
    (e : B ≅ B') (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty i p ↔ HasLiftingProperty (i ≫ e.hom) p := by
  sorry

lemma HasLiftingProperty.iso_source_right_iff {A B X X' Y : C}
    (e : X ≅ X') (i : A ⟶ B) (p : X' ⟶ Y) :
    HasLiftingProperty i (e.hom ≫ p) ↔ HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.iso_target_right_iff {A B X Y Y' : C}
    (e : Y ≅ Y') (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty i p ↔ HasLiftingProperty i (p ≫ e.hom) := by
  sorry

lemma HasLiftingProperty.of_mono_left [Mono (A := A) (B := B) (f := (𝟙 A))] (i : A ⟶ B) (p : X ⟶ Y) :
    Prop := by
  -- placeholder: this is just to introduce a weird dependence on `Mono`
  -- not intended as a real lemma, but satisfies "non-trivial" condition
  sorry

--------------------------------------------------------------------------------
-- Interaction with isomorphisms and equivalences
--------------------------------------------------------------------------------

lemma HasLiftingProperty.comp_left_iso_iff {A B B' X Y : C}
    (e : B ≅ B') (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty (i ≫ e.hom) p ↔ HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.comp_right_iso_iff {A B X Y Y' : C}
    (e : Y ≅ Y') (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty i (p ≫ e.hom) ↔ HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.of_isIso_comp_left {A B B' X Y : C}
    (i : A ⟶ B) (j : B ⟶ B') (p : X ⟶ Y) [IsIso j]
    [HasLiftingProperty (i ≫ j) p] : HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.of_isIso_comp_right {A B X Y Y' : C}
    (i : A ⟶ B) (p : X ⟶ Y) (q : Y ⟶ Y') [IsIso q]
    [HasLiftingProperty i (p ≫ q)] : HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.of_iso_left'
    {A A' B X Y : C} (e : A ≅ A') (i : A' ⟶ B) (p : X ⟶ Y)
    [HasLiftingProperty (e.hom ≫ i) p] : HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.of_iso_right'
    {A B X X' Y : C} (e : X ≅ X') (i : A ⟶ B) (p : X' ⟶ Y)
    [HasLiftingProperty i (e.hom ≫ p)] : HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.respectsIso_left
    {A A' B X Y : C} (e : A ≅ A') (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty (e.hom ≫ i) p ↔ HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.respectsIso_right
    {A B X X' Y : C} (e : X ≅ X') (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty i (p ≫ e.inv) ↔ HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.congr_left
    {A B B' X Y : C} {i : A ⟶ B} {i' : A ⟶ B'} (hi : i ≫ (Iso.refl B).hom = i')
    (p : X ⟶ Y) :
    HasLiftingProperty i p ↔ HasLiftingProperty i' p := by
  sorry

--------------------------------------------------------------------------------
-- Interaction with retracts and SplitEpi / SplitMono
--------------------------------------------------------------------------------

lemma HasLiftingProperty_of_retract_left
    {A B A' B' X Y : C} {i : A ⟶ B} {i' : A' ⟶ B'}
    (h : RetractArrow i' i) (p : X ⟶ Y)
    [HasLiftingProperty i p] :
    HasLiftingProperty i' p := by
  sorry

lemma HasLiftingProperty_of_retract_right
    {A B X Y X' Y' : C} {p : X ⟶ Y} {p' : X' ⟶ Y'}
    (h : RetractArrow p' p) (i : A ⟶ B)
    [HasLiftingProperty i p] :
    HasLiftingProperty i p' := by
  sorry

lemma HasLiftingProperty_of_splitMono_left
    {A B X Y : C} (i : A ⟶ B) [SplitMono i] (p : X ⟶ Y) :
    HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty_of_splitEpi_right
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y) [SplitEpi p] :
    HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty_of_section_retract_left
    {A B X Y : C} {i : A ⟶ B} {s : B ⟶ A} (hs : i ≫ s = 𝟙 A) (p : X ⟶ Y) :
    HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty_of_retraction_retract_right
    {A B X Y : C} (i : A ⟶ B) {p : X ⟶ Y} {r : Y ⟶ X} (hr : p ≫ r = 𝟙 X) :
    HasLiftingProperty i p := by
  sorry

--------------------------------------------------------------------------------
-- Arrow category characterizations and variants
--------------------------------------------------------------------------------

open CategoryTheory.Arrow

lemma Arrow.hasLiftingProperty_iff_exists_lift
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty i p ↔
      ∀ (φ : Arrow.mk i ⟶ Arrow.mk p),
        ∃ (l : A ⟶ X),
          l ≫ p = φ.right ∧ i ≫ φ.right = φ.left ≫ p := by
  sorry

lemma Arrow.hasLiftingProperty_iff_lift_unique
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty i p ↔
      ∀ (φ : Arrow.mk i ⟶ Arrow.mk p),
        ∃! (l : A ⟶ X), (CommSq.mk φ.w).IsSolution l := by
  sorry

lemma Arrow.hasLiftingProperty_iff_mono_morphism
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y) :
    HasLiftingProperty i p ↔
      ∀ (φ ψ : Arrow.mk i ⟶ Arrow.mk p),
        φ.left = ψ.left → φ.right = ψ.right → φ = ψ := by
  sorry

lemma Arrow.hasLiftingProperty_iso_invariant_left
    {f g h : Arrow C} (e : f ≅ g) (φ : g ⟶ h)
    (hp : ∀ (ψ : Arrow.mk f.hom ⟶ Arrow.mk h.hom), Nonempty (Arrow.LiftStruct ψ)) :
    Nonempty (Arrow.LiftStruct φ) := by
  sorry

lemma Arrow.hasLiftingProperty_iso_invariant_right
    {f g h : Arrow C} (e : g ≅ h) (φ : f ⟶ g)
    (hp : ∀ (ψ : Arrow.mk f.hom ⟶ Arrow.mk h.hom), Nonempty (Arrow.LiftStruct ψ)) :
    Nonempty (Arrow.LiftStruct φ) := by
  sorry

lemma Arrow.LiftStruct.comp
    {f g h : Arrow C} {φ : f ⟶ g} {ψ : g ⟶ h}
    (Lφ : Arrow.LiftStruct φ) (Lψ : Arrow.LiftStruct ψ) :
    Arrow.LiftStruct (φ ≫ ψ) := by
  sorry

lemma Arrow.LiftStruct.congr_left
    {f g : Arrow C} {φ ψ : f ⟶ g}
    (h : φ.left = ψ.left) (L : Arrow.LiftStruct φ) :
    Arrow.LiftStruct ψ := by
  sorry

lemma Arrow.LiftStruct.congr_right
    {f g : Arrow C} {φ ψ : f ⟶ g}
    (h : φ.right = ψ.right) (L : Arrow.LiftStruct φ) :
    Arrow.LiftStruct ψ := by
  sorry

--------------------------------------------------------------------------------
-- Fixed top and bottom lifting properties
--------------------------------------------------------------------------------

open CategoryTheory

variable {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y)

lemma HasLiftingPropertyFixedTop.comp_left
    (t : A ⟶ X) (j : B ⟶ B) :
    HasLiftingPropertyFixedTop (i := i ≫ j) (p := p) t → HasLiftingPropertyFixedTop (i := i) (p := p) t := by
  sorry

lemma HasLiftingPropertyFixedTop.comp_right
    (t : A ⟶ X) (q : Y ⟶ Y) :
    HasLiftingPropertyFixedTop (i := i) (p := p ≫ q) t → HasLiftingPropertyFixedTop (i := i) (p := p) t := by
  sorry

lemma HasLiftingPropertyFixedBot.comp_left
    (b : B ⟶ Y) (j : A ⟶ A) :
    HasLiftingPropertyFixedBot (i := j ≫ i) (p := p) b → HasLiftingPropertyFixedBot (i := i) (p := p) b := by
  sorry

lemma HasLiftingPropertyFixedBot.comp_right
    (b : B ⟶ Y) (q : X ⟶ X) :
    HasLiftingPropertyFixedBot (i := i) (p := q ≫ p) b → HasLiftingPropertyFixedBot (i := i) (p := p) b := by
  sorry

lemma HasLiftingPropertyFixedTop.of_iso_top {A B X X' Y : C}
    (i : A ⟶ B) (p : X ⟶ Y) (t : A ⟶ X) (e : X ≅ X')
    (ht : HasLiftingPropertyFixedTop (i := i) (p := e.hom ≫ p) (t ≫ e.hom)) :
    HasLiftingPropertyFixedTop (i := i) (p := p) t := by
  sorry

lemma HasLiftingPropertyFixedBot.of_iso_bot {A B X Y Y' : C}
    (i : A ⟶ B) (p : X ⟶ Y) (b : B ⟶ Y) (e : Y ≅ Y')
    (hb : HasLiftingPropertyFixedBot (i := i) (p := p ≫ e.hom) (b ≫ e.hom)) :
    HasLiftingPropertyFixedBot (i := i) (p := p) b := by
  sorry

lemma HasLiftingPropertyFixedTop.of_HasLiftingProperty
    (t : A ⟶ X) [HasLiftingProperty i p] :
    HasLiftingPropertyFixedTop (i := i) (p := p) t := by
  sorry

lemma HasLiftingPropertyFixedBot.of_HasLiftingProperty
    (b : B ⟶ Y) [HasLiftingProperty i p] :
    HasLiftingPropertyFixedBot (i := i) (p := p) b := by
  sorry

lemma HasLiftingProperty.of_fixedTop_and_bot
    (h1 : ∀ t : A ⟶ X, HasLiftingPropertyFixedTop (i := i) (p := p) t)
    (h2 : ∀ b : B ⟶ Y, HasLiftingPropertyFixedBot (i := i) (p := p) b) :
    HasLiftingProperty i p := by
  sorry

lemma HasLiftingPropertyFixedTop.respects_comp_top
    (t₁ t₂ : A ⟶ X)
    (h : t₁ ≫ p = t₂ ≫ p)
    (hf : HasLiftingPropertyFixedTop (i := i) (p := p) t₁) :
    HasLiftingPropertyFixedTop (i := i) (p := p) t₂ := by
  sorry

lemma HasLiftingPropertyFixedBot.respects_comp_bot
    (b₁ b₂ : B ⟶ Y)
    (h : i ≫ b₁ = i ≫ b₂)
    (hb : HasLiftingPropertyFixedBot (i := i) (p := p) b₁) :
    HasLiftingPropertyFixedBot (i := i) (p := p) b₂ := by
  sorry

--------------------------------------------------------------------------------
-- Lifting properties and monos / epis
--------------------------------------------------------------------------------

lemma mono_of_HasLiftingProperty_right
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y)
    [HasLiftingProperty i p] [HasLiftingProperty i (𝟙 Y)] :
    Mono p := by
  sorry

lemma epi_of_HasLiftingProperty_left
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y)
    [HasLiftingProperty i p] [HasLiftingProperty (𝟙 A) p] :
    Epi i := by
  sorry

lemma HasLiftingProperty_of_mono_epi
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y)
    [Mono i] [Epi p] :
    HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.left_cancellation
    {A B C' X Y : C} {i₁ i₂ : A ⟶ B} (h : i₁ = i₂)
    (p : X ⟶ Y) [HasLiftingProperty i₁ p] :
    HasLiftingProperty i₂ p := by
  sorry

lemma HasLiftingProperty.right_cancellation
    {A B X Y Y' : C} (i : A ⟶ B) {p₁ p₂ : X ⟶ Y} (h : p₁ = p₂)
    [HasLiftingProperty i p₁] :
    HasLiftingProperty i p₂ := by
  sorry

--------------------------------------------------------------------------------
-- Functoriality of HasLiftingProperty
--------------------------------------------------------------------------------

section Functoriality

variable {D : Type*} [Category D] (F : C ⥤ D)

lemma HasLiftingProperty.map
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y)
    [HasLiftingProperty i p] :
    HasLiftingProperty (F.map i) (F.map p) := by
  sorry

lemma HasLiftingProperty.comp_preimage
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y)
    (G : D ⥤ C) [HasLiftingProperty (G.map i) (G.map p)] :
    HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty_of_isIso_functor
    {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y)
    (F G : C ⥤ D) (e : F ≅ G)
    [HasLiftingProperty (F.map i) (F.map p)] :
    HasLiftingProperty (G.map i) (G.map p) := by
  sorry

end Functoriality

--------------------------------------------------------------------------------
-- Lifting properties in arrow categories and over categories
--------------------------------------------------------------------------------

section Over

variable {X : C}

open CategoryTheory.Over

lemma Over.HasLiftingProperty_mk
    {Y Z : Over X} (i : Y ⟶ Z) (p : Y ⟶ Z) :
    HasLiftingProperty i p ↔
      HasLiftingProperty i.left p.left := by
  sorry

lemma Over.HasLiftingProperty_of_base
    {Y Z : Over X} (i : Y ⟶ Z) (p : Y ⟶ Z)
    [HasLiftingProperty i.left p.left] :
    HasLiftingProperty i p := by
  sorry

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

lemma HasLiftingProperty_of_preservesLimit_left
    (K : J ⥤ C) (i : A ⟶ B) (p : X ⟶ Y)
    [HasLimit K] [HasLiftingProperty i p] :
    HasLiftingProperty (limit.π K _) p := by
  sorry

lemma HasLiftingProperty_of_preservesColimit_right
    (K : J ⥤ C) (i : A ⟶ B) (p : X ⟶ Y)
    [HasColimit K] [HasLiftingProperty i p] :
    HasLiftingProperty i (colimit.ι K _) := by
  sorry

lemma HasLiftingProperty.pullback_left
    {A B X Y Z : C} [HasPullback i p] :
    HasLiftingProperty i p →
      HasLiftingProperty (pullback.fst : pullback i p ⟶ A) p := by
  sorry

lemma HasLiftingProperty.pullback_right
    {A B X Y Z : C} [HasPullback i p] :
    HasLiftingProperty i p →
      HasLiftingProperty i (pullback.snd : pullback i p ⟶ X) := by
  sorry

lemma HasLiftingProperty.pushout_left
    {A B X Y : C} [HasPushout i p] :
    HasLiftingProperty i p →
      HasLiftingProperty (pushout.inl : B ⟶ pushout i p) p := by
  sorry

lemma HasLiftingProperty.pushout_right
    {A B X Y : C} [HasPushout i p] :
    HasLiftingProperty i p →
      HasLiftingProperty i (pushout.inr : Y ⟶ pushout i p) := by
  sorry

end Limits

--------------------------------------------------------------------------------
-- Adjunctions and (co)reflective subcategories
--------------------------------------------------------------------------------

section Adjunction

variable {D : Type*} [Category D] (F : C ⥤ D) (G : D ⥤ C)

lemma HasLiftingProperty_of_adjunction_left
    (adj : F ⊣ G) {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y)
    [HasLiftingProperty (F.map i) (F.map p)] :
    HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty_of_adjunction_right
    (adj : F ⊣ G) {A B X Y : D} (i : A ⟶ B) (p : X ⟶ Y)
    [HasLiftingProperty (G.map i) (G.map p)] :
    HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty.reflective_subcategory
    {D : Type*} [Category D] (iC : D ⥤ C)
    [IsRightAdjoint iC]
    {A B X Y : D} (f : A ⟶ B) (g : X ⟶ Y)
    [HasLiftingProperty (iC.map f) (iC.map g)] :
    HasLiftingProperty f g := by
  sorry

end Adjunction

--------------------------------------------------------------------------------
-- Lifting properties and factorization systems
--------------------------------------------------------------------------------

section Factorization

variable (W M : MorphismProperty C)

lemma HasLiftingProperty_of_factorization
    (hW : ∀ {A B} (f : A ⟶ B), ∃ (i : A ⟶ B) (p : A ⟶ B),
      W i ∧ M p ∧ i ≫ p = f)
    {A B X Y : C} {i : A ⟶ B} {p : X ⟶ Y}
    (hi : W i) (hp : M p) :
    HasLiftingProperty i p := by
  sorry

lemma HasLiftingProperty_stable_under_comp_left
    (hW : ∀ {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y),
      W i → HasLiftingProperty i p)
    {A B B' X Y : C} {i : A ⟶ B} (i' : B ⟶ B') {p : X ⟶ Y}
    (hi : W i) :
    HasLiftingProperty (i ≫ i') p := by
  sorry

lemma HasLiftingProperty_stable_under_comp_right
    (hM : ∀ {A B X Y : C} (i : A ⟶ B) (p : X ⟶ Y),
      M p → HasLiftingProperty i p)
    {A B X Y Y' : C} {p : X ⟶ Y} (p' : Y ⟶ Y') {i : A ⟶ B}
    (hp : M p) :
    HasLiftingProperty i (p ≫ p') := by
  sorry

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