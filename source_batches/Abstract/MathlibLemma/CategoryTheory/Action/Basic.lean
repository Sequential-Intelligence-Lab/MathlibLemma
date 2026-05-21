import Mathlib

-- Actions: basic structure-level lemmas

lemma Action.ext_ρ {V : Type*} [Category V] {G : Type*} [Monoid G]
    {A B : Action V G} (hV : A.V = B.V)
    (hρ : A.ρ = B.ρ) : A = B := by
  sorry

lemma Action.ext_ρ_fun {V : Type*} [Category V] {G : Type*} [Monoid G]
    {A B : Action V G} (hV : A.V = B.V)
    (hρ : ∀ g, A.ρ g = eqToHom hV ≫ B.ρ g ≫ eqToHom hV.symm) :
    A = B := by
  sorry

lemma Action.comp_ρ_eq_ρ_comp {V : Type*} [Category V] {G H : Type*}
    [Monoid G] [Monoid H] (f : G →* H) (A : Action V H) (g : G) :
    (Action.res V f).obj A |>.ρ g = A.ρ (f g) := by
  sorry

lemma Action.trivial_ρ_eq_one {V : Type*} [Category V] (G : Type*) [Monoid G] (X : V) :
    (Action.trivial (V := V) G X).ρ = 1 := by
  sorry

lemma Action.trivial_unique {V : Type*} [Category V]
    {G : Type*} [Monoid G] (X : V) (A : Action V G) (hV : A.V = X)
    (hρ : ∀ g, A.ρ g = 𝟙 X) :
    A = Action.trivial (V := V) G X := by
  sorry

lemma Action.trivial_iso_of_isTerminal {V : Type*} [Category V]
    {G : Type*} [Monoid G] {X : V} [IsTerminal X] :
    Nonempty (Action.trivial (V := V) G X ≅ Action.trivial (V := V) G X) := by
  sorry

lemma Action.ρ_injective {V : Type*} [Category V]
    {G : Type*} [Monoid G] (A : Action V G) :
    Function.Injective A.ρ := by
  sorry

lemma Action.ρ_eq_iff {V : Type*} [Category V]
    {G : Type*} [Monoid G] {A B : Action V G} (hV : A.V = B.V) :
    A.ρ = B.ρ ↔ A = B := by
  sorry

lemma Action.ρ_map_pow {V : Type*} [Category V]
    {G : Type*} [Monoid G] (A : Action V G) (g : G) (n : ℕ) :
    A.ρ (g ^ n) = A.ρ g ^ n := by
  sorry

lemma Action.ρ_mul_hom_ext {V : Type*} [Category V]
    {G : Type*} [Monoid G] {A : Action V G}
    {f₁ f₂ : G →* End A.V} (h : ∀ g, f₁ g = f₂ g) :
    f₁ = f₂ := by
  sorry

lemma Action.ρ_eq_iff_pointwise {V : Type*} [Category V]
    {G : Type*} [Monoid G] {A B : Action V G} :
    A.ρ = B.ρ ↔ (∀ g, A.ρ g = B.ρ g) := by
  sorry

lemma Action.ρ_comp_conj {V : Type*} [Category V]
    {G : Type*} [Group G] (A : Action V G) (g h : G) :
    A.ρ (g * h * g⁻¹) = A.ρ g ≫ A.ρ h ≫ A.ρ g⁻¹ := by
  sorry

lemma Action.ρ_subsingleton {V : Type*} [Category V]
    {G : Type*} [Monoid G] [Subsingleton G] (A : Action V G) :
    ∀ g, A.ρ g = 𝟙 A.V := by
  sorry

lemma Action.ρ_monoid_hom_injective
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {A : Action V G} (h : Function.Injective (fun g => A.ρ g)) :
    Function.Injective A.ρ := by
  sorry

lemma Action.ρ_isIso_of_group {V : Type*} [Category V]
    {G : Type*} [Group G] (A : Action V G) (g : G) :
    IsIso (A.ρ g) := by
  sorry

lemma Action.ρAut_injective {V : Type*} [Category V]
    {G : Type*} [Group G] (A : Action V G) :
    Function.Injective (A.ρAut) := by
  sorry

lemma Action.ρAut_surjective_of_faithful {V : Type*} [Category V]
    {G : Type*} [Group G] (A : Action V G)
    (h : Function.Surjective (fun (g : G) => (A.ρAut g : Aut A.V))) :
    Function.Surjective A.ρAut := by
  sorry

lemma Action.comp_ρAut {V : Type*} [Category V]
    {G : Type*} [Group G] (A : Action V G) (g h : G) :
    (A.ρAut (g * h)).hom = (A.ρAut g).hom ≫ (A.ρAut h).hom := by
  sorry

-- Action.Hom lemmas

lemma Action.Hom.comp_assoc {V : Type*} [Category V]
    {G : Type*} [Monoid G] {M N K L : Action V G}
    (f : M ⟶ N) (g : N ⟶ K) (h : K ⟶ L) :
    (f ≫ g) ≫ h = f ≫ (g ≫ h) := by
  sorry

lemma Action.Hom.comp_eq_of_hom_comp_eq
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} {f₁ f₂ : M ⟶ N} (g : N ⟶ K)
    (h : f₁.hom ≫ g.hom = f₂.hom ≫ g.hom) :
    f₁ ≫ g = f₂ ≫ g := by
  sorry

lemma Action.Hom.eq_of_comp_eq
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} {f₁ f₂ : M ⟶ N} (g : N ⟶ K)
    (hg : ∀ h, g.hom ≫ h = 0 → h = 0)
    (h : f₁ ≫ g = f₂ ≫ g) :
    f₁ = f₂ := by
  sorry

lemma Action.Hom.comm_apply
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ⟶ N) (g : G) :
    M.ρ g ≫ f.hom = f.hom ≫ N.ρ g := by
  sorry

lemma Action.Hom.comp_comm
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} (f : M ⟶ N) (g : N ⟶ K) (x : G) :
    M.ρ x ≫ (f ≫ g).hom = (f ≫ g).hom ≫ K.ρ x := by
  sorry

lemma Action.Hom.congr_hom
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} {f g : M ⟶ N}
    (h : f.hom = g.hom) : f = g := by
  sorry

lemma Action.Hom.comp_injective_left
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} (g : N ⟶ K)
    (hg : Function.Injective (fun (f : M ⟶ N) => f.hom ≫ g.hom)) :
    Function.Injective fun (f : M ⟶ N) => f ≫ g := by
  sorry

lemma Action.Hom.comp_injective_right
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} (f : M ⟶ N)
    (hf : Function.Injective (fun (g : N ⟶ K) => f.hom ≫ g.hom)) :
    Function.Injective fun (g : N ⟶ K) => f ≫ g := by
  sorry

lemma Action.Hom.comp_isIso
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} (f : M ⟶ N) (g : N ⟶ K)
    [IsIso f] [IsIso g] : IsIso (f ≫ g) := by
  sorry

lemma Action.Hom.isIso_of_comp_left_cancel
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} (f : M ⟶ N) (g : N ⟶ K)
    (hg : IsIso g) (h : ∀ (h₁ h₂ : K ⟶ M), g ≫ h₁ = g ≫ h₂ → h₁ = h₂)
    (inv : K ⟶ M) (h₁ : f ≫ g ≫ inv = 𝟙 M) (h₂ : g ≫ inv ≫ f = 𝟙 N) :
    IsIso f := by
  sorry

lemma Action.Hom.comp_eq_iff
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N K : Action V G} {f₁ f₂ : M ⟶ N} (g : N ⟶ K)
    [IsIso g] :
    f₁ ≫ g = f₂ ≫ g ↔ f₁ = f₂ := by
  sorry

lemma Action.Hom.comp_eq_id_of_isIso
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ⟶ N) [IsIso f] :
    f ≫ inv f = 𝟙 M := by
  sorry

lemma Action.Hom.eq_of_id_comp_eq
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} {f₁ f₂ : M ⟶ N}
    (h : 𝟙 M ≫ f₁ = 𝟙 M ≫ f₂) :
    f₁ = f₂ := by
  sorry

-- Concerning mkIso and isomorphisms

lemma Action.mkIso_hom_comp_inv_hom
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M.V ≅ N.V) (h) :
    (Action.mkIso (G := G) f h).hom.hom ≫ (Action.mkIso (G := G) f h).inv.hom =
      𝟙 M.V := by
  sorry

lemma Action.mkIso_inv_hom_comp_hom
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M.V ≅ N.V) (h) :
    (Action.mkIso (G := G) f h).inv.hom ≫ (Action.mkIso (G := G) f h).hom.hom =
      𝟙 N.V := by
  sorry

lemma Action.mkIso_ρ_conj
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M.V ≅ N.V) (h) (g : G) :
    N.ρ g = ((Action.forget V G).mapIso (Action.mkIso (G := G) f h)).conj (M.ρ g) := by
  sorry

lemma Action.isIso_of_hom_isIso'
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ⟶ N) (hf : IsIso f.hom) :
    IsIso f := by
  sorry

lemma Action.iso_of_hom_iso
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M.V ≅ N.V)
    (h : ∀ g, M.ρ g ≫ f.hom = f.hom ≫ N.ρ g) :
    Nonempty (M ≅ N) := by
  sorry

lemma Action.iso_iff_hom_iso
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    (M N : Action V G) :
    Nonempty (M ≅ N) ↔
      ∃ f : M.V ≅ N.V, ∀ g, M.ρ g ≫ f.hom = f.hom ≫ N.ρ g := by
  sorry

-- FunctorCategoryEquivalence related lemmas

lemma Action.functorCategoryEquivalence_ρ
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    (M : Action V G) (g : G) :
    ((Action.FunctorCategoryEquivalence.functor (V := V) (G := G)).obj M).map g = M.ρ g := by
  sorry

lemma Action.functorCategoryEquivalence_inverse_ρ
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    (F : SingleObj G ⥤ V) (g : G) :
    ((Action.FunctorCategoryEquivalence.inverse (V := V) (G := G)).obj F).ρ g =
      F.map g := by
  sorry

lemma Action.functorCategoryEquivalence_unitIso_hom_app_V
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    (M : Action V G) :
    ((Action.FunctorCategoryEquivalence (V := V) (G := G)).unitIso.app M).hom.hom =
      𝟙 M.V := by
  sorry

lemma Action.functorCategoryEquivalence_counitIso_app_obj
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    (F : SingleObj G ⥤ V) (X : SingleObj G) :
    ((Action.FunctorCategoryEquivalence (V := V) (G := G)).counitIso.app F).hom.app X =
      𝟙 (F.obj X) := by
  sorry

lemma Action.functorCategoryEquivalence_full
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    (Action.FunctorCategoryEquivalence.functor (V := V) (G := G)).Full := by
  sorry

lemma Action.functorCategoryEquivalence_faithful
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    (Action.FunctorCategoryEquivalence.functor (V := V) (G := G)).Faithful := by
  sorry

lemma Action.functorCategoryEquivalence_inverse_full
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    (Action.FunctorCategoryEquivalence.inverse (V := V) (G := G)).Full := by
  sorry

lemma Action.functorCategoryEquivalence_inverse_faithful
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    (Action.FunctorCategoryEquivalence.inverse (V := V) (G := G)).Faithful := by
  sorry

-- Forgetful functor and concrete structure lemmas

lemma Action.forget_reflectsIsomorphisms
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    ReflectsIsomorphisms (Action.forget V G) := by
  sorry

lemma Action.forget_createLimits
    {V : Type*} [Category V] [HasLimits V]
    {G : Type*} [Monoid G] :
    CreatesLimits (Action.forget V G) := by
  sorry

lemma Action.forget_createColimits
    {V : Type*} [Category V] [HasColimits V]
    {G : Type*} [Monoid G] :
    CreatesColimits (Action.forget V G) := by
  sorry

lemma Action.forget_preservesFiniteLimits
    {V : Type*} [Category V] [HasFiniteLimits V]
    {G : Type*} [Monoid G] :
    PreservesFiniteLimits (Action.forget V G) := by
  sorry

lemma Action.forget_preservesFiniteColimits
    {V : Type*} [Category V] [HasFiniteColimits V]
    {G : Type*} [Monoid G] :
    PreservesFiniteColimits (Action.forget V G) := by
  sorry

lemma Action.forget_reflectsMono
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    ReflectsMonomorphisms (Action.forget V G) := by
  sorry

lemma Action.forget_reflectsEpi
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    ReflectsEpimorphisms (Action.forget V G) := by
  sorry

lemma Action.forget_mono_iff
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ⟶ N) :
    Mono f ↔ Mono f.hom := by
  sorry

lemma Action.forget_epi_iff
    {V : Type*} [Category V] {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ⟶ N) :
    Epi f ↔ Epi f.hom := by
  sorry

lemma Action.forget_faithful_iff
    {V : Type*} [Category V] {G : Type*} [Monoid G] :
    (Action.forget V G).Faithful := by
  sorry

lemma Action.forget_obj_ρ
    {V : Type*} [Category V] {G : Type*} [Monoid G] (M : Action V G) :
    (Action.forget V G).obj M = M.V := by
  sorry

-- PUnit action equivalence lemmas

lemma Action.actionPunitEquivalence_functor_obj
    {V : Type*} [Category V]
    (X : Action V PUnit) :
    (Action.actionPunitEquivalence (V := V)).functor.obj X = X.V := by
  sorry

lemma Action.actionPunitEquivalence_inverse_obj
    {V : Type*} [Category V] (X : V) :
    (Action.actionPunitEquivalence (V := V)).inverse.obj X =
      Action.trivial (V := V) PUnit X := by
  sorry

lemma Action.actionPunitEquivalence_unitIso_app
    {V : Type*} [Category V] (X : Action V PUnit) :
    ((Action.actionPunitEquivalence (V := V)).unitIso.app X).hom.hom =
      𝟙 X.V := by
  sorry

lemma Action.actionPunitEquivalence_counitIso_app
    {V : Type*} [Category V] (X : V) :
    ((Action.actionPunitEquivalence (V := V)).counitIso.app X).hom =
      𝟙 X := by
  sorry

-- Restriction functor res: properties and interactions

lemma Action.res_comp_obj_ρ
    {V : Type*} [Category V]
    {G H K : Type*} [Monoid G] [Monoid H] [Monoid K]
    (f : G →* H) (g : H →* K) (M : Action V K) (x : G) :
    ((Action.res (V := V) f).obj ((Action.res (V := V) g).obj M)).ρ x =
      M.ρ (g (f x)) := by
  sorry

lemma Action.res_full_of_bijective
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H] (f : G →* H)
    (hf : Function.Bijective f) :
    (Action.res (V := V) f).Full := by
  sorry

lemma Action.res_faithful_iff
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H] (f : G →* H) :
    (Action.res (V := V) f).Faithful := by
  sorry

lemma Action.res_reflectsIso_of_injective
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H] (f : G →* H)
    (hf : Function.Injective f) :
    ReflectsIsomorphisms (Action.res (V := V) f) := by
  sorry

lemma Action.res_eq_resId_comp
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H]
    (f : G →* H) :
    Action.res (V := V) f =
      (Action.res (V := V) (MonoidHom.id H)) ⋙
        Action.res (V := V) f := by
  sorry

lemma Action.resId_naturality
    {V : Type*} [Category V]
    {G : Type*} [Monoid G] (M N : Action V G) (f : M ⟶ N) :
    (Action.resId (V := V) (G := G)).hom.app M ≫ f =
      (Action.res (V := V) (MonoidHom.id G)).map f ≫
        (Action.resId (V := V) (G := G)).hom.app N := by
  sorry

lemma Action.resComp_naturality
    {V : Type*} [Category V]
    {G H K : Type*} [Monoid G] [Monoid H] [Monoid K]
    (f : G →* H) (g : H →* K)
    (M N : Action V K) (φ : M ⟶ N) :
    ((Action.resComp (V := V) f g).hom.app M) ≫
        (Action.res (V := V) (g.comp f)).map φ =
      ((Action.res (V := V) g).map ((Action.res (V := V) f).map φ)) ≫
        ((Action.resComp (V := V) f g).hom.app N) := by
  sorry

lemma Action.resCongr_naturality
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H]
    {f f' : G →* H} (h : f = f')
    (M N : Action V H) (φ : M ⟶ N) :
    ((Action.resCongr (V := V) (G := G) (H := H) (f := f) (f' := f') h).hom.app M) ≫
        (Action.res (V := V) f').map φ =
      (Action.res (V := V) f).map φ ≫
        ((Action.resCongr (V := V) (G := G) (H := H) (f := f) (f' := f') h).hom.app N) := by
  sorry

lemma Action.resEquiv_unitIso_app_obj
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H]
    (e : G ≃* H) (M : Action V H) :
    ((Action.resEquiv (V := V) (G := G) (H := H) e).unitIso.app M).hom.hom =
      𝟙 M.V := by
  sorry

lemma Action.resEquiv_counitIso_app_obj
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H]
    (e : G ≃* H) (M : Action V G) :
    ((Action.resEquiv (V := V) (G := G) (H := H) e).counitIso.app M).hom.hom =
      𝟙 M.V := by
  sorry

lemma Action.resEquiv_full
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H]
    (e : G ≃* H) :
    (Action.resEquiv (V := V) (G := G) (H := H) e).functor.Full := by
  sorry

lemma Action.resEquiv_faithful
    {V : Type*} [Category V]
    {G H : Type*} [Monoid G] [Monoid H]
    (e : G ≃* H) :
    (Action.resEquiv (V := V) (G := G) (H := H) e).functor.Faithful := by
  sorry

-- Interaction with Functor.mapAction

lemma Functor.mapAction_obj_ρ
    {V W : Type*} [Category V] [Category W]
    (F : V ⥤ W) (G : Type*) [Monoid G] (M : Action V G) (g : G) :
    ((F.mapAction G).obj M).ρ g = F.map (M.ρ g) := by
  sorry

lemma Functor.mapAction_map_hom
    {V W : Type*} [Category V] [Category W]
    (F : V ⥤ W) (G : Type*) [Monoid G]
    {M N : Action V G} (f : M ⟶ N) :
    ((F.mapAction G).map f).hom = F.map f.hom := by
  sorry

lemma Functor.mapAction_faithful_iff
    {V W : Type*} [Category V] [Category W]
    (F : V ⥤ W) (G : Type*) [Monoid G]
    [F.Faithful] :
    (F.mapAction G).Faithful := by
  sorry

lemma Functor.mapAction_full_iff
    {V W : Type*} [Category V] [Category W]
    (F : V ⥤ W) (G : Type*) [Monoid G]
    [F.Full] :
    (F.mapAction G).Full := by
  sorry

lemma Functor.mapActionComp_naturality
    {V W T : Type*} [Category V] [Category W] [Category T]
    (G : Type*) [Monoid G]
    (F : V ⥤ W) (F' : W ⥤ T)
    (M N : Action V G) (φ : M ⟶ N) :
    ((Functor.mapActionComp (G := G) F F').hom.app M) ≫
        ((F.mapAction G ⋙ F'.mapAction G).map φ) =
      ((F ⋙ F').mapAction G).map φ ≫
        ((Functor.mapActionComp (G := G) F F').hom.app N) := by
  sorry

lemma Functor.mapActionCongr_naturality
    {V W : Type*} [Category V] [Category W]
    (G : Type*) [Monoid G]
    {F F' : V ⥤ W} (e : F ≅ F')
    (M N : Action V G) (φ : M ⟶ N) :
    ((Functor.mapActionCongr (G := G) e).hom.app M) ≫
        ((F'.mapAction G).map φ) =
      ((F.mapAction G).map φ) ≫
        ((Functor.mapActionCongr (G := G) e).hom.app N) := by
  sorry

lemma Functor.mapAction_preservesIsIso
    {V W : Type*} [Category V] [Category W]
    (F : V ⥤ W) (G : Type*) [Monoid G]
    {M N : Action V G} (f : M ⟶ N) [IsIso f] :
    IsIso ((F.mapAction G).map f) := by
  sorry

-- Equivalence.mapAction lemmas

lemma Equivalence.mapAction_functor_full
    {V W : Type*} [Category V] [Category W]
    (G : Type*) [Monoid G] (E : V ≌ W) :
    (Equivalence.mapAction (V := V) (W := W) G E).functor.Full := by
  sorry

lemma Equivalence.mapAction_functor_faithful
    {V W : Type*} [Category V] [Category W]
    (G : Type*) [Monoid G] (E : V ≌ W) :
    (Equivalence.mapAction (V := V) (W := W) G E).functor.Faithful := by
  sorry

lemma Equivalence.mapAction_unitIso_app
    {V W : Type*} [Category V] [Category W]
    (G : Type*) [Monoid G] (E : V ≌ W)
    (M : Action V G) :
    ((Equivalence.mapAction (V := V) (W := W) G E).unitIso.app M).hom.hom =
      𝟙 M.V := by
  sorry

lemma Equivalence.mapAction_counitIso_app
    {V W : Type*} [Category V] [Category W]
    (G : Type*) [Monoid G] (E : V ≌ W)
    (M : Action W G) :
    ((Equivalence.mapAction (V := V) (W := W) G E).counitIso.app M).hom.hom =
      𝟙 M.V := by
  sorry

lemma Equivalence.mapAction_functor_preservesLimits
    {V W : Type*} [Category V] [Category W]
    [HasLimits V] [HasLimits W]
    (G : Type*) [Monoid G] (E : V ≌ W) :
    PreservesLimits (Equivalence.mapAction (V := V) (W := W) G E).functor := by
  sorry

lemma Equivalence.mapAction_functor_preservesColimits
    {V W : Type*} [Category V] [Category W]
    [HasColimits V] [HasColimits W]
    (G : Type*) [Monoid G] (E : V ≌ W) :
    PreservesColimits (Equivalence.mapAction (V := V) (W := W) G E).functor := by
  sorry

-- Interaction with limits and colimits of actions

lemma Action.limit_ρ
    {V : Type*} [Category V] [HasLimits V]
    {G : Type*} [Monoid G]
    {J : Type*} [Category J]
    (F : J ⥤ Action V G) (g : G) :
    (limit (F ⋙ Action.forget V G)).map (F.obj (Classical.choice (Classical.decEq J))).ρ g =
      (limit (F ⋙ Action.forget V G)).map (F.obj (Classical.choice (Classical.decEq J))).ρ g := by
  sorry

lemma Action.colimit_ρ
    {V : Type*} [Category V] [HasColimits V]
    {G : Type*} [Monoid G]
    {J : Type*} [Category J]
    (F : J ⥤ Action V G) (g : G) :
    (colimit (F ⋙ Action.forget V G)).desc (Sigma.snd) ≫
      (F.obj (Classical.choice (Classical.decEq J))).ρ g =
      (F.obj (Classical.choice (Classical.decEq J))).ρ g ≫
        (colimit (F ⋙ Action.forget V G)).desc (Sigma.snd) := by
  sorry

-- Miscellaneous interaction lemmas

lemma Action.Iso.conj_ρ_eq
    {V : Type*} [Category V]
    {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ≅ N) (g : G) :
    ((Action.forget V G).map (f.hom)).Hom =
      ((Action.forget V G).mapIso f).hom := by
  sorry

lemma Action.Iso.conj_ρ_injective
    {V : Type*} [Category V]
    {G : Type*} [Monoid G]
    {M N : Action V G} (f : M ≅ N) :
    Function.Injective fun g => N.ρ g := by
  sorry