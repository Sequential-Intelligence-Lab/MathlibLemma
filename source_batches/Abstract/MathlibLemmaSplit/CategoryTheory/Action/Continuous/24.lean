import Mathlib


/-!
The lemmas below are intentionally left with `sorry` as proofs.
They are meant as a collection of potential future additions to mathlib,
inspired by the file about `ContAction` and its interaction with other parts
of category theory and topology.
-/

variable {V W T : Type*} [Category V] [Category W] [Category T]
variable [HasForget V] [HasForget W] [HasForget₂ V TopCat] [HasForget₂ W TopCat]
variable (G H K : Type*) [Monoid G] [Monoid H] [Monoid K]
variable [TopologicalSpace G] [TopologicalSpace H] [TopologicalSpace K]

open CategoryTheory
open CategoryTheory.Action
open Topology
open scoped Topology

/-
  Basic properties of `Action.IsContinuous` and `ContAction`.
-/

lemma Action.isContinuous_iff_forall_smul_continuous
    (X : Action V G) :
    X.IsContinuous ↔
      ∀ x : (CategoryTheory.forget₂ _ TopCat).obj X,
        Continuous fun g : G => (CategoryTheory.forget₂ _ TopCat).map (X.ρ g) x := by
  sorry

lemma Action.isContinuous_of_comp_right
    (X : Action V G) (Y : TopCat) (f : (CategoryTheory.forget₂ _ TopCat).obj X ⟶ Y)
    (hf : Continuous f) (hX : X.IsContinuous) :
    Continuous fun p : G × (CategoryTheory.forget₂ _ TopCat).obj X =>
      f ((CategoryTheory.forget₂ _ TopCat).map (X.ρ p.1) p.2) := by
  sorry

lemma Action.isContinuous_of_comp_left
    (X : Action V G) (Y : TopCat)
    (f : Y ⟶ (CategoryTheory.forget₂ _ TopCat).obj X)
    (hf : Continuous f) (hX : X.IsContinuous) :
    Continuous fun p : G × Y =>
      (CategoryTheory.forget₂ _ TopCat).map (X.ρ p.1) (f p.2) := by
  sorry

lemma Action.isContinuous_induced
    {X : Action V G} {α : Type*} [TopologicalSpace α]
    (f : α → (CategoryTheory.forget₂ _ TopCat).obj X)
    (hf : Continuous f) (hX : X.IsContinuous) :
    Continuous fun p : G × α =>
      (CategoryTheory.forget₂ _ TopCat).map (X.ρ p.1) (f p.2) := by
  sorry

lemma Action.isContinuous_of_restrict
    (X : Action V G) (S : Set ((CategoryTheory.forget₂ _ TopCat).obj X))
    (hX : X.IsContinuous) :
    Continuous fun p : G × S =>
      (CategoryTheory.forget₂ _ TopCat).map (X.ρ p.1) p.2 := by
  sorry

lemma Action.isContinuous_subtype_val
    (X : Action V G) (S : Set ((CategoryTheory.forget₂ _ TopCat).obj X))
    (hX : X.IsContinuous) :
    ContinuousSMul G (Subtype.instTopologicalSpace S) := by
  sorry

lemma Action.isContinuous_closedEmbedding
    (X : Action V G) {Y : TopCat}
    (f : (CategoryTheory.forget₂ _ TopCat).obj X ⟶ Y)
    (hf : ClosedEmbedding f)
    (hX : X.IsContinuous) :
    Continuous fun p : G × Y =>
      f ((CategoryTheory.forget₂ _ TopCat).map (X.ρ p.1)
        ((Classical.choice hf.1).choose.invFun p.2)) := by
  sorry

lemma Action.isContinuous_range_restrict
    (X : Action V G) {Y : TopCat}
    (f : (CategoryTheory.forget₂ _ TopCat).obj X ⟶ Y)
    (hf : Continuous f)
    (hX : X.IsContinuous) :
    ContinuousSMul G (Subtype.instTopologicalSpace (Set.range f)) := by
  sorry

lemma Action.isContinuous_quot
    (X : Action V G) (r : Setoid ((CategoryTheory.forget₂ _ TopCat).obj X))
    (hX : X.IsContinuous) :
    ContinuousSMul G (Quot.instTopologicalSpace r) := by
  sorry

lemma ContAction.forget₂_TopCat_faithful :
    (CategoryTheory.forget₂ (ContAction V G) TopCat).Faithful := by
  sorry

lemma ContAction.forget₂_Action_faithful :
    (CategoryTheory.forget₂ (ContAction V G) (Action V G)).Faithful := by
  sorry

lemma ContAction.forget₂_V_faithful :
    (CategoryTheory.forget₂ (ContAction V G) V).Faithful := by
  sorry

lemma ContAction.action_obj_IsContinuous (X : ContAction V G) :
    (X.obj).IsContinuous := by
  sorry

lemma ContAction.forget₂_TopCat_obj
    (X : ContAction V G) :
    (CategoryTheory.forget₂ (ContAction V G) TopCat).obj X =
      (CategoryTheory.forget₂ (Action V G) TopCat).obj X.obj := by
  sorry

lemma ContAction.comp_hom_ext
    {X Y : ContAction V G}
    {f g : X ⟶ Y}
    (h : (CategoryTheory.forget₂ (ContAction V G) TopCat).map f =
      (CategoryTheory.forget₂ (ContAction V G) TopCat).map g) :
    f = g := by
  sorry

lemma ContAction.comp_hom_ext_V
    {X Y : ContAction V G}
    {f g : X ⟶ Y}
    (h : (CategoryTheory.forget₂ (ContAction V G) V).map f =
      (CategoryTheory.forget₂ (ContAction V G) V).map g) :
    f = g := by
  sorry

lemma ContAction.comp_hom_ext_Action
    {X Y : ContAction V G}
    {f g : X ⟶ Y}
    (h : (CategoryTheory.forget₂ (ContAction V G) (Action V G)).map f =
      (CategoryTheory.forget₂ (ContAction V G) (Action V G)).map g) :
    f = g := by
  sorry

lemma ContAction.forget₂_Action_full :
    (CategoryTheory.forget₂ (ContAction V G) (Action V G)).Full := by
  sorry

lemma ContAction.forget₂_V_full_of_Action_full
    [Full (CategoryTheory.forget₂ (Action V G) V)] :
    (CategoryTheory.forget₂ (ContAction V G) V).Full := by
  sorry

lemma ContAction.forget₂_TopCat_full_of_Action_full
    [Full (CategoryTheory.forget₂ (Action V G) TopCat)] :
    (CategoryTheory.forget₂ (ContAction V G) TopCat).Full := by
  sorry

lemma ContAction.forget₂_V_reflectsIso
    [ReflectsIsomorphisms (CategoryTheory.forget₂ (Action V G) V)] :
    ReflectsIsomorphisms (CategoryTheory.forget₂ (ContAction V G) V) := by
  sorry

lemma ContAction.forget₂_TopCat_reflectsIso
    [ReflectsIsomorphisms (CategoryTheory.forget₂ (Action V G) TopCat)] :
    ReflectsIsomorphisms (CategoryTheory.forget₂ (ContAction V G) TopCat) := by
  sorry

lemma ContAction.comp_isIso_of_forget₂_TopCat
    {X Y : ContAction V G} (f : X ⟶ Y)
    [IsIso ((CategoryTheory.forget₂ (ContAction V G) TopCat).map f)] :
    IsIso f := by
  sorry

lemma ContAction.comp_isIso_of_forget₂_V
    {X Y : ContAction V G} (f : X ⟶ Y)
    [IsIso ((CategoryTheory.forget₂ (ContAction V G) V).map f)] :
    IsIso f := by
  sorry

lemma ContAction.comp_isIso_of_forget₂_Action
    {X Y : ContAction V G} (f : X ⟶ Y)
    [IsIso ((CategoryTheory.forget₂ (ContAction V G) (Action V G)).map f)] :
    IsIso f := by
  sorry

lemma ContAction.forget₂_TopCat_isIso_iff
    {X Y : ContAction V G} (f : X ⟶ Y) :
    IsIso ((CategoryTheory.forget₂ (ContAction V G) TopCat).map f) ↔ IsIso f := by
  sorry

lemma ContAction.forget₂_V_isIso_iff
    {X Y : ContAction V G} (f : X ⟶ Y) :
    IsIso ((CategoryTheory.forget₂ (ContAction V G) V).map f) ↔ IsIso f := by
  sorry

lemma ContAction.forget₂_Action_isIso_iff
    {X Y : ContAction V G} (f : X ⟶ Y) :
    IsIso ((CategoryTheory.forget₂ (ContAction V G) (Action V G)).map f) ↔ IsIso f := by
  sorry

lemma ContAction.hasLimits_of_Action
    [HasLimits (Action V G)] :
    HasLimits (ContAction V G) := by
  sorry

lemma ContAction.hasColimits_of_Action
    [HasColimits (Action V G)] :
    HasColimits (ContAction V G) := by
  sorry

lemma ContAction.forget₂_Action_preserves_limits
    [HasLimits (ContAction V G)] :
    PreservesLimits (CategoryTheory.forget₂ (ContAction V G) (Action V G)) := by
  sorry

lemma ContAction.forget₂_Action_preserves_colimits
    [HasColimits (ContAction V G)] :
    PreservesColimits (CategoryTheory.forget₂ (ContAction V G) (Action V G)) := by
  sorry

lemma ContAction.forget₂_TopCat_preserves_limits
    [HasLimits (ContAction V G)] :
    PreservesLimits (CategoryTheory.forget₂ (ContAction V G) TopCat) := by
  sorry

lemma ContAction.forget₂_TopCat_preserves_colimits
    [HasColimits (ContAction V G)] :
    PreservesColimits (CategoryTheory.forget₂ (ContAction V G) TopCat) := by
  sorry

lemma ContAction.forget₂_V_preserves_limits
    [HasLimits (ContAction V G)] :
    PreservesLimits (CategoryTheory.forget₂ (ContAction V G) V) := by
  sorry

lemma ContAction.forget₂_V_preserves_colimits
    [HasColimits (ContAction V G)] :
    PreservesColimits (CategoryTheory.forget₂ (ContAction V G) V) := by
  sorry

lemma ContAction.limit_isContinuous
    {J : Type*} [SmallCategory J]
    (F : J ⥤ ContAction V G) [HasLimit F] :
    (limit F).obj.IsContinuous := by
  sorry

lemma ContAction.colimit_isContinuous
    {J : Type*} [SmallCategory J]
    (F : J ⥤ ContAction V G) [HasColimit F] :
    (colimit F).obj.IsContinuous := by
  sorry

lemma ContAction.comp_forget₂_TopCat_forget
    : (CategoryTheory.forget₂ (ContAction V G) TopCat) ⋙
        (CategoryTheory.forget TopCat) =
      CategoryTheory.forget (ContAction V G) := by
  sorry

lemma ContAction.forget₂_TopCat_obj_eq
    (X : ContAction V G) :
    ((CategoryTheory.forget₂ (ContAction V G) TopCat).obj X).α =
      ((CategoryTheory.forget (ContAction V G)).obj X) := by
  sorry

/-
  Discrete continuous actions.
-/

lemma DiscreteContAction.isDiscrete_iff
    (X : DiscreteContAction V G) :
    DiscreteTopology ((CategoryTheory.forget₂ (DiscreteContAction V G) TopCat).obj X) := by
  sorry

lemma DiscreteContAction.forget₂_ContAction_faithful :
    (CategoryTheory.forget₂ (DiscreteContAction V G) (ContAction V G)).Faithful := by
  sorry

lemma DiscreteContAction.forget₂_ContAction_full :
    (CategoryTheory.forget₂ (DiscreteContAction V G) (ContAction V G)).Full := by
  sorry

lemma DiscreteContAction.forget₂_TopCat_faithful :
    (CategoryTheory.forget₂ (DiscreteContAction V G) TopCat).Faithful := by
  sorry

lemma DiscreteContAction.forget₂_TopCat_reflectsIso :
    ReflectsIsomorphisms (CategoryTheory.forget₂ (DiscreteContAction V G) TopCat) := by
  sorry

lemma DiscreteContAction.forget₂_ContAction_reflectsIso :
    ReflectsIsomorphisms (CategoryTheory.forget₂ (DiscreteContAction V G) (ContAction V G)) := by
  sorry

lemma DiscreteContAction.forget₂_TopCat_isIso_iff
    {X Y : DiscreteContAction V G} (f : X ⟶ Y) :
    IsIso ((CategoryTheory.forget₂ (DiscreteContAction V G) TopCat).map f) ↔ IsIso f := by
  sorry

lemma DiscreteContAction.forget₂_ContAction_isIso_iff
    {X Y : DiscreteContAction V G} (f : X ⟶ Y) :
    IsIso ((CategoryTheory.forget₂ (DiscreteContAction V G) (ContAction V G)).map f) ↔
      IsIso f := by
  sorry

lemma DiscreteContAction.hasLimits_of_ContAction
    [HasLimits (ContAction V G)] :
    HasLimits (DiscreteContAction V G) := by
  sorry

lemma DiscreteContAction.hasColimits_of_ContAction
    [HasColimits (ContAction V G)] :
    HasColimits (DiscreteContAction V G) := by
  sorry

lemma DiscreteContAction.limit_discrete
    {J : Type*} [SmallCategory J]
    (F : J ⥤ DiscreteContAction V G) [HasLimit F] :
    (limit F).property := by
  sorry

lemma DiscreteContAction.colimit_discrete
    {J : Type*} [SmallCategory J]
    (F : J ⥤ DiscreteContAction V G) [HasColimit F] :
    (colimit F).property := by
  sorry

lemma DiscreteContAction.of_ContAction_isDiscrete
    (X : ContAction V G)
    (hX : DiscreteTopology ((CategoryTheory.forget₂ _ TopCat).obj X)) :
    DiscreteContAction V G := by
  sorry

lemma DiscreteContAction.forget₂_TopCat_obj
    (X : DiscreteContAction V G) :
    (CategoryTheory.forget₂ (DiscreteContAction V G) TopCat).obj X =
      (CategoryTheory.forget₂ (ContAction V G) TopCat).obj X.obj := by
  sorry

lemma DiscreteContAction.comp_hom_ext
    {X Y : DiscreteContAction V G}
    {f g : X ⟶ Y}
    (h : (CategoryTheory.forget₂ (DiscreteContAction V G) TopCat).map f =
      (CategoryTheory.forget₂ (DiscreteContAction V G) TopCat).map g) :
    f = g := by
  sorry

/-
  Restriction of scalars `ContAction.res`.
-/

namespace ContAction

variable {V G H K}
/-- `Equivalence.mapContAction` is compatible with composition of equivalences. -/
lemma Equivalence.mapContAction_trans
    (E₁ : V ≌ W) (E₂ : W ≌ T)
    (H₁ : ∀ X : ContAction V G,
      ((E₁.functor.mapAction G).obj X.obj).IsContinuous)
    (H₁' : ∀ X : ContAction W G,
      ((E₁.inverse.mapAction G).obj X.obj).IsContinuous)
    (H₂ : ∀ X : ContAction W G,
      ((E₂.functor.mapAction G).obj X.obj).IsContinuous)
    (H₂' : ∀ X : ContAction T G,
      ((E₂.inverse.mapAction G).obj X.obj).IsContinuous)
    (Hcomp₁ :
      ∀ X : ContAction V G,
        (((E₁.trans E₂).functor.mapAction G).obj X.obj).IsContinuous)
    (Hcomp₂ :
      ∀ X : ContAction T G,
        (((E₁.trans E₂).inverse.mapAction G).obj X.obj).IsContinuous) :
    Equivalence.mapContAction (G := G) (E₁.trans E₂) Hcomp₁ Hcomp₂ ≅
      (Equivalence.mapContAction (G := G) E₁ H₁ H₁').trans
        (Equivalence.mapContAction (G := G) E₂ H₂ H₂') := by
  sorry

end TopologicalGroupLike
