import Mathlib

universe u v w

variable {P P' P'' : TopCat.{u} → Prop}

structure Dummy := mk ::
  (X : Type)

/-! ### Basic coercion / equality lemmas for `CompHausLike` -/

lemma CompHausLike.ext {P : TopCat.{u} → Prop} {X Y : CompHausLike P}
    (h : (X : TopCat) = (Y : TopCat)) : X = Y := by
  -- nontrivial because of structure fields and proof-irrelevance issues
  sorry

lemma CompHausLike.ext_iff {P : TopCat.{u} → Prop} {X Y : CompHausLike P} :
    X = Y ↔ (X : TopCat) = (Y : TopCat) := by
  sorry

lemma CompHausLike.ext_top_eq {P : TopCat.{u} → Prop} {X Y : CompHausLike P}
    (h : (X : TopCat) = (Y : TopCat)) :
    X = Y := by
  -- just a variant of `CompHausLike.ext` for simp
  sorry

lemma CompHausLike.toTop_injective (P : TopCat.{u} → Prop) :
    Function.Injective (fun X : CompHausLike P => (X : TopCat)) := by
  sorry

lemma CompHausLike.toTop_inj_iff {P : TopCat.{u} → Prop} {X Y : CompHausLike P} :
    (X : TopCat) = Y ↔ X = Y := by
  sorry

@[simp] lemma CompHausLike.coe_mk {P : TopCat.{u} → Prop}
    {X : TopCat} [CompactSpace X] [T2Space X] {hP : P X} :
    (({ toTop := X, is_compact := ‹_›, is_hausdorff := ‹_›, prop := hP } :
      CompHausLike P) : TopCat) = X := rfl

@[simp] lemma CompHausLike.coeSort_toTop {P : TopCat.{u} → Prop} (X : CompHausLike P) :
    ((X.toTop : TopCat) : Type _) = (X : Type _) := rfl

lemma CompHausLike.compactSpace_iff {P : TopCat.{u} → Prop} (X : CompHausLike P) :
    CompactSpace X ↔ True := by
  -- uses `attribute [instance] is_compact`
  sorry

lemma CompHausLike.t2Space_iff {P : TopCat.{u} → Prop} (X : CompHausLike P) :
    T2Space X ↔ True := by
  sorry

lemma CompHausLike.hasProp_iff {P : TopCat.{u} → Prop} (X : CompHausLike P) :
    CompHausLike.HasProp P X ↔ True := by
  sorry

/-! ### Interaction with `CompHausLike.of` and `HasProp` -/

lemma CompHausLike.of_injective {P : TopCat.{u} → Prop}
    (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompHausLike.HasProp P X] :
    Function.Injective (fun _ : Unit => (CompHausLike.of P X)) := by
  -- silly, but nontrivial structurally
  sorry

lemma CompHausLike.of_eq_iff {P : TopCat.{u} → Prop}
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y] :
    CompHausLike.of P X = CompHausLike.of P Y ↔
      Nonempty (Homeomorph X Y) := by
  -- equality of bundled compact Hausdorff spaces ↔ existence of a homeomorphism
  sorry

lemma CompHausLike.of_homeomorphic {P : TopCat.{u} → Prop}
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y]
    (h : X ≃ₜ Y) :
    CompHausLike.of P X ≅ CompHausLike.of P Y := by
  sorry

lemma CompHausLike.hasProp_of_mk {P : TopCat.{u} → Prop}
    (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hP : P (TopCat.of X)) :
    CompHausLike.HasProp P X := by
  sorry

lemma CompHausLike.of_prop_eq {P : TopCat.{u} → Prop}
    (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (hP₁ hP₂ : P (TopCat.of X)) :
    (show CompHausLike.HasProp P X from ⟨hP₁⟩) =
    (show CompHausLike.HasProp P X from ⟨hP₂⟩) := by
  -- proof-irrelevance lemma
  sorry

/-! ### `ofHom` and continuous maps -/

lemma CompHausLike.ofHom_injective
    (P : TopCat.{u} → Prop)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y] :
    Function.Injective (CompHausLike.ofHom P (X := X) (Y := Y)) := by
  -- uses extensionality of morphisms
  sorry

lemma CompHausLike.ofHom_surjective_of_surjective
    (P : TopCat.{u} → Prop)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y]
    (f : C(X, Y)) (hf : Function.Surjective f) :
    ∃ g : (CompHausLike.of P X ⟶ CompHausLike.of P Y),
      (ConcreteCategory.hom g) = f := by
  sorry

lemma CompHausLike.ofHom_eq_iff
    (P : TopCat.{u} → Prop)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y]
    {f g : C(X, Y)} :
    CompHausLike.ofHom P f = CompHausLike.ofHom P g ↔ f = g := by
  sorry

@[simp] lemma CompHausLike.ofHom_const
    (P : TopCat.{u} → Prop)
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [CompactSpace Y] [T2Space X] [T2Space Y]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y]
    (y : Y) :
    CompHausLike.ofHom P (ContinuousMap.const X y) =
      CompHausLike.const (CompHausLike.of P X) (s := (y : CompHausLike.of P Y)) := by
  sorry

lemma CompHausLike.comp_eq_comp_ofHom
    {P : TopCat.{u} → Prop}
    {X Y Z : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    [CompactSpace X] [CompactSpace Y] [CompactSpace Z]
    [T2Space X] [T2Space Y] [T2Space Z]
    [CompHausLike.HasProp P X] [CompHausLike.HasProp P Y] [CompHausLike.HasProp P Z]
    (f : C(X, Y)) (g : C(Y, Z)) :
    CompHausLike.ofHom P (g.comp f) =
      CompHausLike.ofHom P f ≫ CompHausLike.ofHom P g := by
  -- should match the existing lemma but specialized form
  sorry

/-! ### Functors `toCompHausLike` and `compHausLikeToTop` -/

lemma CompHausLike.toCompHausLike_obj_coe
    {P P' : TopCat.{u} → Prop}
    (h : ∀ X : CompHausLike P, P X.toTop → P' X.toTop)
    (X : CompHausLike P) :
    ((CompHausLike.toCompHausLike h).obj X : TopCat) = (X : TopCat) := by
  sorry

lemma CompHausLike.toCompHausLike_id
    (P : TopCat.{u} → Prop) :
    CompHausLike.toCompHausLike (P := P) (P' := P)
      (fun X => id) = 𝟭 (CompHausLike P) := by
  sorry

lemma CompHausLike.toCompHausLike_comp
    {P P' P'' : TopCat.{u} → Prop}
    (h₁ : ∀ X : CompHausLike P, P X.toTop → P' X.toTop)
    (h₂ : ∀ X : CompHausLike P', P' X.toTop → P'' X.toTop) :
    CompHausLike.toCompHausLike h₁ ⋙
      CompHausLike.toCompHausLike h₂ =
      CompHausLike.toCompHausLike
        (fun X hp => h₂ _ (h₁ _ hp)) := by
  sorry

lemma CompHausLike.compHausLikeToTop_forget
    (P : TopCat.{u} → Prop) :
    CompHausLike.compHausLikeToTop P =
      CategoryTheory.forget (CompHausLike P) := by
  sorry

lemma CompHausLike.compHausLikeToTop_faithful_iff
    (P : TopCat.{u} → Prop)
    {X Y : CompHausLike P} (f g : X ⟶ Y) :
    (CompHausLike.compHausLikeToTop P).map f =
      (CompHausLike.compHausLikeToTop P).map g ↔ f = g := by
  sorry

lemma CompHausLike.compHausLikeToTop_obj_isCompact
    (P : TopCat.{u} → Prop) (X : CompHausLike P) :
    CompactSpace ((CompHausLike.compHausLikeToTop P).obj X) := by
  -- just a registration lemma
  sorry

lemma CompHausLike.compHausLikeToTop_obj_isT2
    (P : TopCat.{u} → Prop) (X : CompHausLike P) :
    T2Space ((CompHausLike.compHausLikeToTop P).obj X) := by
  sorry

/-! ### Epi / mono / isIso characterizations -/

lemma CompHausLike.epi_iff_surjective'
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ⟶ Y) :
    Epi f ↔ Function.Surjective f := by
  -- stronger equivalence version
  sorry

lemma CompHausLike.epi_iff_closedEmbedding
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P} (f : X ⟶ Y) :
    Epi f ↔ Function.Surjective f := by
  -- placeholder for a fancier closed-embedding characterization
  sorry

lemma CompHausLike.mono_iff_injective'
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ⟶ Y) :
    Mono f ↔ Function.Injective f := by
  sorry

lemma CompHausLike.isIso_iff_bijective
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ⟶ Y) :
    IsIso f ↔ Function.Bijective f := by
  sorry

lemma CompHausLike.iso_iff_homeo
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} :
    Nonempty (X ≅ Y) ↔ Nonempty (X ≃ₜ Y) := by
  sorry

lemma CompHausLike.iso_of_mono_epi
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ⟶ Y)
    (hf_mono : Mono f) (hf_epi : Epi f) :
    IsIso f := by
  -- uses compact Hausdorff + topological arguments
  sorry

/-! ### `isoOfBijective`, `isoOfHomeo`, `homeoOfIso`, `isoEquivHomeo` properties -/

lemma CompHausLike.isoOfBijective_hom
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P}
    (f : X ⟶ Y) (hf : Function.Bijective f) :
    ((CompHausLike.isoOfBijective (P := P) f hf).hom) = f := by
  sorry

lemma CompHausLike.isoOfBijective_inv_bijective
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P}
    (f : X ⟶ Y) (hf : Function.Bijective f) :
    Function.Bijective (CompHausLike.isoOfBijective (P := P) f hf).inv := by
  sorry

lemma CompHausLike.isoOfHomeo_hom
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (h : X ≃ₜ Y) :
    (CompHausLike.isoOfHomeo (P := P) h).hom = h := by
  sorry

lemma CompHausLike.isoOfHomeo_inv
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (h : X ≃ₜ Y) :
    (CompHausLike.isoOfHomeo (P := P) h).inv = h.symm := by
  sorry

lemma CompHausLike.homeoOfIso_hom
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ≅ Y) :
    (CompHausLike.homeoOfIso (P := P) f).toContinuousMap =
      (CompHausLike.compHausLikeToTop P).map f.hom := by
  sorry

lemma CompHausLike.homeoOfIso_inv
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ≅ Y) :
    (CompHausLike.homeoOfIso (P := P) f).symm.toContinuousMap =
      (CompHausLike.compHausLikeToTop P).map f.inv := by
  sorry

lemma CompHausLike.isoEquivHomeo_left_inv
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} :
    Function.LeftInverse
      (CompHausLike.isoEquivHomeo (P := P) (X := X) (Y := Y)).invFun
      (CompHausLike.isoEquivHomeo (P := P) (X := X) (Y := Y)).toFun := by
  sorry

lemma CompHausLike.isoEquivHomeo_right_inv
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} :
    Function.RightInverse
      (CompHausLike.isoEquivHomeo (P := P) (X := X) (Y := Y)).invFun
      (CompHausLike.isoEquivHomeo (P := P) (X := X) (Y := Y)).toFun := by
  sorry

/-! ### Constants and evaluation lemmas -/

@[simp] lemma CompHausLike.const_apply
    {P : TopCat.{u} → Prop}
    (T S : CompHausLike P) (s : S) (t : T) :
    (CompHausLike.const (P := P) T (S := S) s) t = s := by
  sorry

lemma CompHausLike.const_injective
    {P : TopCat.{u} → Prop}
    (T S : CompHausLike P) :
    Function.Injective (fun s : S => (CompHausLike.const (P := P) T (S := S) s)) := by
  sorry

lemma CompHausLike.const_mono
    {P : TopCat.{u} → Prop}
    (T S : CompHausLike P) (s : S) :
    Mono (CompHausLike.const (P := P) T (S := S) s) := by
  sorry

lemma CompHausLike.const_not_epi_of_nonempty
    {P : TopCat.{u} → Prop}
    (T S : CompHausLike P) [Nonempty T] [Nonempty S]
    (s : S) (h : ¬IsEmpty S) :
    ¬ Epi (CompHausLike.const (P := P) T (S := S) s) := by
  sorry

/-! ### IsClosedMap and closures / images -/

lemma CompHausLike.isClosedMap_image_closure_subset
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P} (f : X ⟶ Y)
    (A : Set X) :
    closure (f '' A) ⊆ f '' closure A := by
  sorry

lemma CompHausLike.isClosedMap_preimage_closure_subset
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P} (f : X ⟶ Y)
    (B : Set Y) :
    f ⁻¹' closure B ⊆ closure (f ⁻¹' B) := by
  sorry

lemma CompHausLike.image_compact_isClosed
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P} (f : X ⟶ Y)
    (K : Set X) (hK : IsCompact K) :
    IsClosed (f '' K) := by
  sorry

lemma CompHausLike.isClosedMap_image_closed
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P} (f : X ⟶ Y)
    (C : Set X) (hC : IsClosed C) :
    IsClosed (f '' C) := by
  sorry

/-! ### Products and limits-style lemmas -/

lemma CompHausLike.prod_obj
    (P : TopCat.{u} → Prop)
    (X Y : CompHausLike P)
    (hP : P ((X.toTop ⨯ Y.toTop))) :
    ∃ Z : CompHausLike P, (Z : TopCat) = (X.toTop ⨯ Y.toTop) := by
  sorry

lemma CompHausLike.fst_continuous
    {P : TopCat.{u} → Prop}
    (X Y : CompHausLike P)
    (hP : P (X.toTop ⨯ Y.toTop)) :
    Continuous (fun p : (X.toTop ⨯ Y.toTop) => p.1) := by
  sorry

lemma CompHausLike.snd_continuous
    {P : TopCat.{u} → Prop}
    (X Y : CompHausLike P)
    (hP : P (X.toTop ⨯ Y.toTop)) :
    Continuous (fun p : (X.toTop ⨯ Y.toTop) => p.2) := by
  sorry

/-! ### Interaction with `Profinite`, `CompHaus`, etc. (as special cases of `P`) -/

lemma CompHausLike.True_is_CompHaus :
    (CompHausLike (fun _ : TopCat => True)) ≃
    (CompHausLike (fun _ : TopCat => True)) := by
  -- silly base equivalence; would interact with actual `CompHaus` alias
  sorry

lemma CompHausLike.totallyDisconnected_of_Profinite
    (X : CompHausLike (fun X => TotallyDisconnectedSpace X)) :
    TotallyDisconnectedSpace (X : TopCat) := by
  sorry

lemma CompHausLike.secondCountable_of_LightProfinite
    (X : CompHausLike (fun X =>
      TotallyDisconnectedSpace X ∧ SecondCountableTopology X)) :
    SecondCountableTopology (X : TopCat) := by
  sorry

lemma CompHausLike.totallyDisconnected_of_LightProfinite
    (X : CompHausLike (fun X =>
      TotallyDisconnectedSpace X ∧ SecondCountableTopology X)) :
    TotallyDisconnectedSpace (X : TopCat) := by
  sorry

lemma CompHausLike.extremallyDisconnected_of_Stonean
    (X : CompHausLike (fun X => ExtremallyDisconnected X)) :
    ExtremallyDisconnected (X : TopCat) := by
  sorry

/-! ### Reflects isomorphisms / forgetful functor lemmas -/

lemma CompHausLike.forget_reflects_isIso_iff
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ⟶ Y) :
    IsIso ((CategoryTheory.forget (CompHausLike P)).map f) ↔ IsIso f := by
  sorry

lemma CompHausLike.forget_faithful
    (P : TopCat.{u} → Prop) :
    (CategoryTheory.forget (CompHausLike P)).Faithful := by
  sorry

lemma CompHausLike.forget_full_iff
    (P : TopCat.{u} → Prop) :
    (CategoryTheory.forget (CompHausLike P)).Full ↔
    (∀ X Y, True) := by
  -- placeholder for some characterization
  sorry

/-! ### Subtype / closed subsets as `CompHausLike` -/

lemma CompHausLike.closedSubtype
    {P : TopCat.{u} → Prop}
    (X : CompHausLike P) (S : Set X) (hS : IsClosed S)
    (hP : P (TopCat.of S)) :
    CompHausLike P := by
  -- object representing a closed subset with subspace topology
  sorry

lemma CompHausLike.closedSubtype_inclusion
    {P : TopCat.{u} → Prop}
    (X : CompHausLike P) (S : Set X) (hS : IsClosed S)
    (hP : P (TopCat.of S)) :
    (CompHausLike.closedSubtype (P := P) X S hS hP) ⟶ X := by
  sorry

lemma CompHausLike.closedSubtype_mono
    {P : TopCat.{u} → Prop}
    (X : CompHausLike P) (S : Set X) (hS : IsClosed S)
    (hP : P (TopCat.of S)) :
    Mono (CompHausLike.closedSubtype_inclusion (P := P) X S hS hP) := by
  sorry

/-! ### Quotients of `CompHausLike` -/

lemma CompHausLike.quotient_compactHausLike
    {P : TopCat.{u} → Prop}
    (X : CompHausLike P) (r : X → X → Prop)
    [IsClosed (Quot.mk r ⁻¹' {x | True})] :
    ∃ Y : CompHausLike P, True := by
  -- placeholder for existence of quotients under some conditions
  sorry

/-! ### Miscellaneous interaction with `ContinuousMap`, `C(α, β)` -/

lemma CompHausLike.compact_preimage_of_closed
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ⟶ Y) (C : Set Y)
    (hC : IsClosed C) :
    IsCompact (f ⁻¹' C) := by
  sorry

lemma CompHausLike.compact_preimage_of_compact
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ⟶ Y) (K : Set Y)
    (hK : IsCompact K) :
    IsCompact (f ⁻¹' K) := by
  sorry

lemma CompHausLike.closedEmbedding_of_injective_closed
    {P : TopCat.{u} → Prop}
    {X Y : CompHausLike P} (f : X ⟶ Y)
    (hf : Function.Injective f)
    (hC : ∀ C, IsClosed C → IsClosed (f '' C)) :
    ClosedEmbedding f := by
  sorry

/-! ### More category-theoretic lemmas -/

lemma CompHausLike.hasEqualizers
    (P : TopCat.{u} → Prop) :
    CategoryTheory.Limits.HasEqualizers (CompHausLike P) := by
  sorry

lemma CompHausLike.hasCoequalizers
    (P : TopCat.{u} → Prop) :
    CategoryTheory.Limits.HasCoequalizers (CompHausLike P) := by
  sorry

lemma CompHausLike.epi_iff_isIso_of_mono
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P}
    (f : X ⟶ Y) (hf_mono : Mono f) :
    Epi f ↔ IsIso f := by
  sorry

lemma CompHausLike.mono_iff_isIso_of_epi
    {P : TopCat.{u} → Prop} {X Y : CompHausLike P}
    (f : X ⟶ Y) (hf_epi : Epi f) :
    Mono f ↔ IsIso f := by
  sorry

/-! ### Interaction with finite types, discrete topology, etc. -/

lemma CompHausLike.finite_discrete_compactHausLike
    {P : TopCat.{u} → Prop}
    (α : Type u) [Fintype α]
    [TopologicalSpace α] [DiscreteTopology α]
    [CompactSpace α] [T2Space α]
    [CompHausLike.HasProp P α] :
    Nonempty (CompHausLike P) := by
  sorry

lemma CompHausLike.finite_subtype_compact
    {P : TopCat.{u} → Prop}
    (X : CompHausLike P) (s : Finset X) :
    IsCompact (s : Set X) := by
  sorry