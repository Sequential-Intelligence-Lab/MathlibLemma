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

/-- Compatibility of `res` with identity homomorphism. -/
lemma res_id :
    ContAction.res (V := V) (G := G) (ContinuousMonoidHom.id G) =
      𝟭 (ContAction V G) := by
  sorry

/-- Restriction of scalars along the inclusion of a submonoid. -/
lemma res_subtype_val (S : Submonoid G) :
    ContAction.res (V := V) (G := G) (H := S)
      (ContinuousMonoidHom.comp
        (ContinuousMonoidHom.id G)
        (ContinuousMonoidHom.subtypeVal S)) =
      ContAction.res (V := V) (G := G) (H := G)
        (ContinuousMonoidHom.id G) := by
  sorry

/-- Restriction of scalars preserves isomorphisms of objects. -/
lemma res_map_isIso
    (f : G →ₜ* H) {X Y : ContAction V H} (e : X ≅ Y) :
    (res (V := V) f).map e.hom =
      (res (V := V) f).map e.inv ≫
        (res (V := V) f).map e.hom := by
  sorry

/-- `res` reflects isomorphisms of morphisms. -/
lemma res_reflectsIso
    (f : G →ₜ* H) :
    ReflectsIsomorphisms (res (V := V) f) := by
  sorry

/-- Natural isomorphism between two-step and one-step restriction already exists as `resComp`,
    but we can express a pointwise isomorphism on objects. -/
lemma resComp_obj_iso
    (f : G →ₜ* H) (h : H →ₜ* K) (X : ContAction V K) :
    ((res (V := V) (G := G) (H := K) (h.comp f)).obj X) ≅
      ((res (V := V) (G := H) (H := K) h).obj
        ((res (V := V) (G := G) (H := H) f).obj X)) := by
  sorry

/-- Compatibility of `resCongr` with composition of homomorphisms. -/
lemma resCongr_trans
    (f₁ f₂ f₃ : G →ₜ* H) (h₁ : f₁ = f₂) (h₂ : f₂ = f₃) :
    resCongr (V := V) f₁ f₃ (by simpa [h₁, h₂]) =
      resCongr (V := V) f₁ f₂ h₁ ≪≫ resCongr (V := V) f₂ f₃ h₂ := by
  sorry

/-- Symmetry of `resCongr`. -/
lemma resCongr_symm
    (f f' : G →ₜ* H) (h : f = f') :
    (resCongr (V := V) f f' h).symm = resCongr (V := V) f' f h.symm := by
  sorry

/-- `resEquiv` composed with its inverse is naturally isomorphic to identity. -/
lemma resEquiv_unit
    (e : G ≃ₜ* H) :
    resEquiv (V := V) e ⋙ resEquiv (V := V) e.symm ≅
      𝟭 (ContAction V G) := by
  sorry

/-- The inverse equivalence of `resEquiv`. -/
lemma resEquiv_inverse
    (e : G ≃ₜ* H) :
    (resEquiv (V := V) e).symm = resEquiv (V := V) e.symm := by
  sorry

/-- `resEquiv` preserves isomorphisms of objects. -/
lemma resEquiv_isIso_obj
    (e : G ≃ₜ* H) (X Y : ContAction V H) (f : X ⟶ Y) [IsIso f] :
    IsIso ((resEquiv (V := V) e).functor.map f) := by
  sorry

/-- `resEquiv` preserves limits. -/
lemma resEquiv_preservesLimits
    [HasLimits (ContAction V H)] (e : G ≃ₜ* H) :
    PreservesLimits (resEquiv (V := V) e).functor := by
  sorry

/-- `resEquiv` preserves colimits. -/
lemma resEquiv_preservesColimits
    [HasColimits (ContAction V H)] (e : G ≃ₜ* H) :
    PreservesColimits (resEquiv (V := V) e).functor := by
  sorry

/-- `res` along a surjective continuous monoid hom is conservative. -/
lemma res_conservative
    (f : G →ₜ* H) (hf : Function.Surjective f) :
    CategoryTheory.Conservative (res (V := V) f) := by
  sorry

/-- `res` preserves limits. -/
lemma res_preservesLimits
    (f : G →ₜ* H) [HasLimits (ContAction V H)] :
    PreservesLimits (res (V := V) f) := by
  sorry

/-- `res` preserves colimits. -/
lemma res_preservesColimits
    (f : G →ₜ* H) [HasColimits (ContAction V H)] :
    PreservesColimits (res (V := V) f) := by
  sorry

end ContAction

/-
  `Functor.mapContAction` and related constructions.
-/

namespace CategoryTheory

namespace Functor

variable {G}

/-- `mapContAction` on objects agrees with `mapAction` followed by inclusion. -/
lemma mapContAction_obj_eq
    (F : V ⥤ W)
    (Hc : ∀ X : ContAction V G, ((F.mapAction G).obj X.obj).IsContinuous)
    (X : ContAction V G) :
    (mapContAction (G := G) F Hc).obj X =
      ⟨(F.mapAction G).obj X.obj, Hc X⟩ := by
  sorry

/-- `mapContAction` preserves isomorphisms. -/
lemma mapContAction_map_isIso
    (F : V ⥤ W)
    (Hc : ∀ X : ContAction V G, ((F.mapAction G).obj X.obj).IsContinuous)
    {X Y : ContAction V G} (f : X ⟶ Y) [IsIso f] :
    IsIso ((mapContAction (G := G) F Hc).map f) := by
  sorry

/-- `mapContAction` is faithful if `F` is faithful. -/
lemma mapContAction_faithful
    (F : V ⥤ W) [F.Faithful]
    (Hc : ∀ X : ContAction V G, ((F.mapAction G).obj X.obj).IsContinuous) :
    (mapContAction (G := G) F Hc).Faithful := by
  sorry

/-- `mapContAction` is full if `F` is full. -/
lemma mapContAction_full
    (F : V ⥤ W) [F.Full]
    (Hc : ∀ X : ContAction V G, ((F.mapAction G).obj X.obj).IsContinuous) :
    (mapContAction (G := G) F Hc).Full := by
  sorry

/-- `mapContAction` reflects isomorphisms if `F` does. -/
lemma mapContAction_reflectsIso
    (F : V ⥤ W) [ReflectsIsomorphisms F]
    (Hc : ∀ X : ContAction V G, ((F.mapAction G).obj X.obj).IsContinuous) :
    ReflectsIsomorphisms (mapContAction (G := G) F Hc) := by
  sorry

/-- Comparison of `mapContAction` with composition of functors on morphisms. -/
lemma mapContActionComp_map
    {T : Type*} [Category T] [HasForget T] [HasForget₂ T TopCat]
    (F : V ⥤ W)
    (Hc : ∀ X : ContAction V G, ((F.mapAction G).obj X.obj).IsContinuous)
    (F' : W ⥤ T)
    (Hc' : ∀ X : ContAction W G, ((F'.mapAction G).obj X.obj).IsContinuous)
    {X Y : ContAction V G} (f : X ⟶ Y) :
    ((mapContAction (G := G) (F ⋙ F')
        (fun X ↦ Hc' ((mapContAction (G := G) F Hc).obj X))).map f) =
      ((mapContAction (G := G) F Hc).map f) |>
        (mapContAction (G := G) F' Hc').map := by
  sorry

/-- `mapContActionCongr` is natural in `X`. -/
lemma mapContActionCongr_naturality
    {F F' : V ⥤ W} (e : F ≅ F')
    (H : ∀ X : ContAction V G, ((F.mapAction G).obj X.obj).IsContinuous)
    (H' : ∀ X : ContAction V G, ((F'.mapAction G).obj X.obj).IsContinuous)
    {X Y : ContAction V G} (f : X ⟶ Y) :
    ((mapContActionCongr (G := G) e H H').hom.app X) ≫
        (mapContAction (G := G) F' H').map f =
      (mapContAction (G := G) F H).map f ≫
        (mapContActionCongr (G := G) e H H').hom.app Y := by
  sorry

/-- `mapContActionCongr` is compatible with composition of natural isomorphisms. -/
lemma mapContActionCongr_trans
    {F F' F'' : V ⥤ W} (e₁ : F ≅ F') (e₂ : F' ≅ F'')
    (H : ∀ X : ContAction V G, ((F.mapAction G).obj X.obj).IsContinuous)
    (H' : ∀ X : ContAction V G, ((F'.mapAction G).obj X.obj).IsContinuous)
    (H'' : ∀ X : ContAction V G, ((F''.mapAction G).obj X.obj).IsContinuous) :
    mapContActionCongr (G := G) (e₁ ≪≫ e₂) H H'' =
      mapContActionCongr (G := G) e₁ H H' ≪≫
        mapContActionCongr (G := G) e₂ H' H'' := by
  sorry

/-- `mapContActionCongr` for identity is identity. -/
lemma mapContActionCongr_refl
    (F : V ⥤ W)
    (H : ∀ X : ContAction V G, ((F.mapAction G).obj X.obj).IsContinuous) :
    mapContActionCongr (G := G) (Iso.refl F) H H =
      Iso.refl (mapContAction (G := G) F H) := by
  sorry

end Functor

/-
  `Equivalence.mapContAction`.
-/

variable {G}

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

/-- `Equivalence.mapContAction` preserves isomorphisms. -/
lemma Equivalence.mapContAction_functor_isIso
    (E : V ≌ W)
    (H₁ : ∀ X : ContAction V G, ((E.functor.mapAction G).obj X.obj).IsContinuous)
    (H₂ : ∀ X : ContAction W G, ((E.inverse.mapAction G).obj X.obj).IsContinuous)
    {X Y : ContAction V G} (f : X ⟶ Y) [IsIso f] :
    IsIso ((Equivalence.mapContAction (G := G) E H₁ H₂).functor.map f) := by
  sorry

/-- The unit iso of `mapContAction` is natural in `X`. -/
lemma Equivalence.mapContAction_unitIso_naturality
    (E : V ≌ W)
    (H₁ : ∀ X : ContAction V G, ((E.functor.mapAction G).obj X.obj).IsContinuous)
    (H₂ : ∀ X : ContAction W G, ((E.inverse.mapAction G).obj X.obj).IsContinuous)
    {X Y : ContAction V G} (f : X ⟶ Y) :
    ((Equivalence.mapContAction (G := G) E H₁ H₂).unitIso.app X) ≫
        ((Equivalence.mapContAction (G := G) E H₁ H₂).functor.map
          ((Equivalence.mapContAction (G := G) E H₁ H₂).inverse.map f)) =
      f ≫
        ((Equivalence.mapContAction (G := G) E H₁ H₂).unitIso.app Y) := by
  sorry

/-- The counit iso of `mapContAction` is natural in `X`. -/
lemma Equivalence.mapContAction_counitIso_naturality
    (E : V ≌ W)
    (H₁ : ∀ X : ContAction V G, ((E.functor.mapAction G).obj X.obj).IsContinuous)
    (H₂ : ∀ X : ContAction W G, ((E.inverse.mapAction G).obj X.obj).IsContinuous)
    {X Y : ContAction W G} (f : X ⟶ Y) :
    ((Equivalence.mapContAction (G := G) E H₁ H₂).functor.map
        ((Equivalence.mapContAction (G := G) E H₁ H₂).inverse.map f)) ≫
      ((Equivalence.mapContAction (G := G) E H₁ H₂).counitIso.app Y) =
      ((Equivalence.mapContAction (G := G) E H₁ H₂).counitIso.app X) ≫ f := by
  sorry

/-- `mapContAction` along an equivalence is an equivalence of categories of continuous actions. -/
lemma Equivalence.mapContAction_isEquivalence
    (E : V ≌ W)
    (H₁ : ∀ X : ContAction V G, ((E.functor.mapAction G).obj X.obj).IsContinuous)
    (H₂ : ∀ X : ContAction W G, ((E.inverse.mapAction G).obj X.obj).IsContinuous) :
    (Equivalence.mapContAction (G := G) E H₁ H₂).IsEquivalence := by
  sorry

end CategoryTheory

/-
  Misc interaction lemmas with topological algebra.
-/

section TopologicalGroupLike

variable {G}

/-- The action underlying a `ContAction` is automatically a `ContinuousSMul`. -/
lemma ContAction.instContinuousSMul
    (X : ContAction V G) :
    ContinuousSMul G ((CategoryTheory.forget₂ _ TopCat).obj X) := by
  sorry

/-- The product of two continuous actions (in a product category) is continuous. -/
lemma ContAction.prod_isContinuous
    {V₁ V₂ : Type*} [Category V₁] [Category V₂]
    [HasForget V₁] [HasForget V₂]
    [HasForget₂ V₁ TopCat] [HasForget₂ V₂ TopCat]
    (X : ContAction V₁ G) (Y : ContAction V₂ G) :
    ContinuousSMul G
      ((CategoryTheory.forget₂ _ TopCat).obj X ×
        (CategoryTheory.forget₂ _ TopCat).obj Y) := by
  sorry

/-- The coproduct of a family of continuous actions is continuous, if it exists. -/
lemma ContAction.sigma_isContinuous
    {ι : Type*} (X : ι → ContAction V G) :
    ContinuousSMul G
      ((Sigma fun i => (CategoryTheory.forget₂ _ TopCat).obj (X i))) := by
  sorry

/-- Pullback of the action along a continuous map on the underlying space is continuous. -/
lemma ContAction.compContinuousSMul
    (X : ContAction V G)
    {α : Type*} [TopologicalSpace α]
    (f : α → (CategoryTheory.forget₂ _ TopCat).obj X)
    (hf : Continuous f) :
    Continuous fun p : G × α =>
      (CategoryTheory.forget₂ _ TopCat).map (X.obj.ρ p.1) (f p.2) := by
  sorry

end TopologicalGroupLike