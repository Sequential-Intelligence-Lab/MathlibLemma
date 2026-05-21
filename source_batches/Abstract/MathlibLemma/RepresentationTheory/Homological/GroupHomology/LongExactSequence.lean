import Mathlib

lemma groupHomology.map_id
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) (n : ℕ) :
    groupHomology.map (𝟙 (Rep k G)) (𝟙 M) n =
      (CategoryTheory.id _) := by
  sorry

lemma groupHomology.map_comp
    {k G H J : Type _} [CommRing k] [Group G] [Group H] [Group J]
    {M : Rep k G} {N : Rep k H} {P : Rep k J}
    (φ₁ : G →* H) (φ₂ : H →* J)
    (f : M ⟶ (Rep.map φ₁).obj N) (g : N ⟶ (Rep.map φ₂).obj P)
    (n : ℕ) :
    groupHomology.map (φ₂.comp φ₁)
        ((Rep.map φ₁).map g ≫ f) n =
      groupHomology.map φ₂ g n ≫ groupHomology.map φ₁ f n := by
  sorry

lemma groupHomology.map_iso_comp_hom
    {k G H : Type _} [CommRing k] [Group G] [Group H]
    {M : Rep k G} {N : Rep k H}
    (φ : G ≃* H) (e : M ≅ (Rep.map φ.toMonoidHom).obj N) (n : ℕ) :
    groupHomology.map φ.toMonoidHom e.hom n ≫
        groupHomology.map φ.symm.toMonoidHom e.inv n =
      𝟙 _ := by
  sorry

lemma groupHomology.zero_of_isEmpty
    {k G : Type _} [CommRing k] [Group G]
    [IsEmpty G] (M : Rep k G) (n : ℕ) :
    IsEmpty (groupHomology M n) := by
  sorry

lemma groupHomology.trivial_action_isCoinvariants
    {k G : Type _} [CommRing k] [Group G]
    (V : ModuleCat k) (n : ℕ) :
    groupHomology ((Rep.trivial k G).obj V) n ≅
      (if h : n = 0 then
        (CategoryTheory.isoWhiskerRight (ModuleCat.quotIso _ _).symm _)
      else 0) := by
  sorry

lemma groupHomology.zero_group
    {k : Type _} [CommRing k]
    (M : ModuleCat k) (n : ℕ) :
    groupHomology ((Rep.trivial k (PUnit)).obj M) n ≅
      (if h : n = 0 then M else 0) := by
  sorry

lemma groupHomology.of_trivial_rep_inj
    {k G : Type _} [CommRing k] [Group G]
    {M N : ModuleCat k} {f : M ⟶ N} (n : ℕ)
    (hf : Function.Injective f) :
    Function.Injective
      (groupHomology.map (MonoidHom.id G)
        ((Rep.trivial k G).map f) n) := by
  sorry

lemma groupHomology.of_trivial_rep_surj
    {k G : Type _} [CommRing k] [Group G]
    {M N : ModuleCat k} {f : M ⟶ N} (n : ℕ)
    (hf : Function.Surjective f) :
    Function.Surjective
      (groupHomology.map (MonoidHom.id G)
        ((Rep.trivial k G).map f) n) := by
  sorry

lemma groupHomology.shift_dimension_vanish
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) {n m : ℕ} (h : n < m)
    (hM : ∀ p ≥ m, IsEmpty (inhomogeneousChains M).X p) :
    groupHomology M n = 0 := by
  sorry

lemma inhomogeneousChains_finite_presentation
    {k G : Type _} [CommRing k] [Group G]
    {M : Rep k G}
    [hfin : Module.Finite k M.1] :
    ∀ n : ℕ, Module.Finite k ((inhomogeneousChains M).X n) := by
  sorry

lemma inhomogeneousChains_preserves_directSum
    {k G : Type _} [CommRing k] [Group G]
    (ι : Type _) (M : ι → Rep k G) :
    Nonempty
      (inhomogeneousChains
        (⨁ i, M i) ≅
       HomologicalComplex.directSum (fun i => inhomogeneousChains (M i))) := by
  sorry

lemma chainsFunctor_map_shortExact_of_isIso
    {k G : Type _} [CommRing k] [Group G]
    {X Y : ShortComplex (Rep k G)} (e : X ≅ Y)
    (hX : ShortExact X) :
    ShortExact (Y.map (chainsFunctor k G)) := by
  sorry

lemma groupHomology.δ_naturality_shortExact
    {k G : Type _} [CommRing k] [Group G]
    {X Y : ShortComplex (Rep k G)} (hX : ShortExact X) (hY : ShortExact Y)
    (φ : X ⟶ Y) (hφ : φ.IsIso)
    {i j : ℕ} (hij : j + 1 = i) :
    groupHomology.δ hX i j hij ≫
        groupHomology.map (MonoidHom.id G) φ.τ₁ i =
      groupHomology.map (MonoidHom.id G) φ.τ₃ j ≫
        groupHomology.δ hY i j hij := by
  sorry

lemma groupHomology.δ_comp_iso_left
    {k G : Type _} [CommRing k] [Group G]
    {X Y : ShortComplex (Rep k G)} (hX : ShortExact X)
    (e₁ : X.X₁ ≅ Y.X₁) (e₂ : X.X₂ ≅ Y.X₂) (e₃ : X.X₃ ≅ Y.X₃)
    (i j : ℕ) (hij : j + 1 = i) :
    groupHomology.δ hX i j hij ≫
        groupHomology.map (MonoidHom.id G) e₁.hom j =
      groupHomology.map (MonoidHom.id G) e₃.hom i ≫
        groupHomology.δ
          (by admit : ShortExact
            (ShortComplex.mk _ _)) i j hij := by
  sorry

lemma groupHomology.δ_zero_of_split
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (s : X.X₂ ⟶ X.X₁) (hs : s ≫ X.f = 𝟙 _) :
    ∀ i j hij, groupHomology.δ hX i j hij = 0 := by
  sorry

lemma groupHomology.δ_eq_zero_of_exact_middle
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) (h : groupHomology X.X₂ n = 0) :
    groupHomology.δ hX (n + 1) n rfl = 0 := by
  sorry

lemma groupHomology.δ_comp_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    groupHomology.δ hX (n + 2) (n + 1) rfl ≫
      groupHomology.δ hX (n + 1) n rfl = 0 := by
  sorry

lemma groupHomology.longExact_exact_triple
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    Exact
      (groupHomology.map (MonoidHom.id G) X.f n)
      (groupHomology.map (MonoidHom.id G) X.g n) ∧
    Exact
      (groupHomology.map (MonoidHom.id G) X.g n)
      (groupHomology.δ hX (n + 1) n rfl) ∧
    Exact
      (groupHomology.δ hX (n + 1) n rfl)
      (groupHomology.map (MonoidHom.id G) X.f (n - 1)) := by
  sorry

lemma groupHomology.δ_of_isIso_middle
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) [IsIso (groupHomology.map (MonoidHom.id G) X.X₂ n)] :
    IsIso (groupHomology.δ hX (n + 1) n rfl) := by
  sorry

lemma groupHomology.δ_congr
    {k G : Type _} [CommRing k] [Group G]
    {X Y : ShortComplex (Rep k G)} (hX : ShortExact X) (hY : ShortExact Y)
    (e₁ : X.X₁ ≅ Y.X₁) (e₂ : X.X₂ ≅ Y.X₂) (e₃ : X.X₃ ≅ Y.X₃)
    (hf : e₁.hom ≫ Y.f = X.f ≫ e₂.hom)
    (hg : e₂.hom ≫ Y.g = X.g ≫ e₃.hom)
    (i j : ℕ) (hij : j + 1 = i) :
    groupHomology.map (MonoidHom.id G) e₃.hom i ≫
        groupHomology.δ hY i j hij =
      groupHomology.δ hX i j hij ≫
        groupHomology.map (MonoidHom.id G) e₁.hom j := by
  sorry

lemma chainsFunctor_preserves_kernel
    {k G : Type _} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B) (n : ℕ) :
    Nonempty
      ((HomologicalComplex.eval _ _ n).map
          ((chainsFunctor k G).map (Rep.kernel₄ f)) ≅
       HomologicalComplex.kernel
          ((chainsFunctor k G).map f)) := by
  sorry

lemma chainsFunctor_preserves_cokernel
    {k G : Type _} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B) (n : ℕ) :
    Nonempty
      ((HomologicalComplex.eval _ _ n).map
          ((chainsFunctor k G).map (Rep.cokernel₄ f)) ≅
       HomologicalComplex.cokernel
          ((chainsFunctor k G).map f)) := by
  sorry

lemma groupHomology.map_invariants_iso
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) (n : ℕ) :
    groupHomology M n ⟶
      groupHomology ((Rep.invariantsFunctor k G).obj M) n := by
  sorry

lemma groupHomology.map_coinvariants_iso
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) (n : ℕ) :
    groupHomology M n ⟶
      groupHomology ((Rep.coinvariantsFunctor k G).obj M) n := by
  sorry

lemma groupHomology.map_induction_resriction
    {k G H : Type _} [CommRing k] [Group G] [Group H]
    (φ : G →* H) (M : Rep k G) (n : ℕ) :
    groupHomology ((Rep.map φ).obj M) n ⟶
      groupHomology M n := by
  sorry

lemma groupHomology.δ_smul
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) (a : k) (x : groupHomology X.X₃ (n + 1)) :
    groupHomology.δ hX (n + 1) n rfl (a • x) =
      a • groupHomology.δ hX (n + 1) n rfl x := by
  sorry

lemma groupHomology.δ_add
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) (x y : groupHomology X.X₃ (n + 1)) :
    groupHomology.δ hX (n + 1) n rfl (x + y) =
      groupHomology.δ hX (n + 1) n rfl x +
      groupHomology.δ hX (n + 1) n rfl y := by
  sorry

lemma groupHomology.mapShortComplex₂_exact_0
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (i : ℕ) :
    (groupHomology.mapShortComplex₂ X i).Exact := by
  sorry

lemma groupHomology.δ_respects_iso_X₁
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (e : X.X₁ ≅ X.X₁) (n : ℕ) :
    groupHomology.δ hX (n + 1) n rfl ≫
      groupHomology.map (MonoidHom.id G) e.hom n =
    groupHomology.δ hX (n + 1) n rfl := by
  sorry

lemma groupHomology.δ_respects_iso_X₃
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (e : X.X₃ ≅ X.X₃) (n : ℕ) :
    groupHomology.map (MonoidHom.id G) e.hom (n + 1) ≫
      groupHomology.δ hX (n + 1) n rfl =
    groupHomology.δ hX (n + 1) n rfl := by
  sorry

lemma groupHomology.δ_comp_H0_map
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X) :
    groupHomology.δ hX 1 0 rfl ≫
      groupHomology.map (MonoidHom.id G) X.f 0 = 0 := by
  sorry

lemma groupHomology.δ1_square_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X) :
    groupHomology.δ hX 2 1 rfl ≫
      groupHomology.δ hX 1 0 rfl = 0 := by
  sorry

lemma inhomogeneousChains_exact_of_repExact
    {k G : Type _} [CommRing k] [Group G]
    {X Y Z : Rep k G}
    (f : X ⟶ Y) (g : Y ⟶ Z)
    (hfg : f ≫ g = 0)
    (hex : ∀ n, Function.Surjective
      ((inhomogeneousChains X).d (n + 1) n)) :
    Exact f g := by
  sorry

lemma groupHomology.vanishing_of_projective
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) [Module.Projective k M.1]
    (n : ℕ) (hn : 1 ≤ n) :
    groupHomology M n = 0 := by
  sorry

lemma groupHomology.vanishing_of_injective
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) [Module.Injective k M.1]
    (n : ℕ) (hn : 1 ≤ n) :
    groupHomology M n = 0 := by
  sorry

lemma groupHomology.mapShortComplex₃_comm_f
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    {i j : ℕ} (hij : j + 1 = i) :
    (groupHomology.mapShortComplex₃ hX hij).f ≫
      groupHomology.map (MonoidHom.id G) X.f j =
    groupHomology.map (MonoidHom.id G) X.g i ≫
      (groupHomology.mapShortComplex₁ hX hij).f := by
  sorry

lemma groupHomology.mapShortComplex₁_comm_g
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    {i j : ℕ} (hij : j + 1 = i) :
    (groupHomology.mapShortComplex₁ hX hij).g ≫
      groupHomology.map (MonoidHom.id G) X.g j =
    groupHomology.map (MonoidHom.id G) X.f i ≫
      (groupHomology.mapShortComplex₃ hX hij).g := by
  sorry

lemma groupHomology.δ0_of_split_mono
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (s : X.X₁ ⟶ X.X₂) (hs : X.f ≫ s = 𝟙 _) :
    groupHomology.δ hX 1 0 rfl = 0 := by
  sorry

lemma groupHomology.δ1_of_split_epi
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (r : X.X₃ ⟶ X.X₂) (hr : r ≫ X.g = 𝟙 _) :
    groupHomology.δ hX 2 1 rfl = 0 := by
  sorry

lemma groupHomology.δ_natural_in_n
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n m : ℕ) (h : n = m) :
    groupHomology.δ hX (n + 1) n rfl =
      groupHomology.δ hX (m + 1) m rfl := by
  sorry

lemma groupHomology.δ_zero_of_H_prev_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) (hprev : groupHomology X.X₁ n = 0) :
    groupHomology.δ hX (n + 1) n rfl = 0 := by
  sorry

lemma groupHomology.δ_zero_of_H_next_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) (hnext : groupHomology X.X₃ (n + 1) = 0) :
    groupHomology.δ hX (n + 1) n rfl = 0 := by
  sorry

lemma groupHomology.δ_surjective_of_prev_exact
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ)
    (hex : Exact
      (groupHomology.map (MonoidHom.id G) X.g (n + 1))
      (groupHomology.δ hX (n + 2) (n + 1) rfl)) :
    Function.Surjective
      (groupHomology.δ hX (n + 1) n rfl) := by
  sorry

lemma groupHomology.δ_injective_of_next_exact
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ)
    (hex : Exact
      (groupHomology.δ hX (n + 1) n rfl)
      (groupHomology.map (MonoidHom.id G) X.f n)) :
    Function.Injective
      (groupHomology.δ hX (n + 1) n rfl) := by
  sorry

lemma groupHomology.δ_homologySequence_eq
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ) :
    groupHomology.δ hX (n + 1) n rfl =
      (HomologicalComplex.HomologySequence.δ
        (groupHomology.map_chainsFunctor_shortExact hX) (n + 1) n (by simp)) := by
  sorry

lemma groupHomology.δ0_trivial_representation
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (ModuleCat k)}
    (hX : ShortExact X) :
    groupHomology.δ
      (k := k) (G := G)
      (X := (X.map (Rep.trivial k G)))
      1 0 rfl = 0 := by
  sorry

lemma groupHomology.δ1_trivial_representation
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (ModuleCat k)}
    (hX : ShortExact X) :
    groupHomology.δ
      (k := k) (G := G)
      (X := (X.map (Rep.trivial k G)))
      2 1 rfl = 0 := by
  sorry

lemma groupHomology.δ_isIso_of_strictExact_middle
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X)
    (n : ℕ)
    (hmid0 : groupHomology X.X₂ (n + 1) = 0)
    (hmid1 : groupHomology X.X₂ n = 0) :
    IsIso (groupHomology.δ hX (n + 1) n rfl) := by
  sorry

lemma groupHomology.δ_comm_with_tensor_left
    {k G : Type _} [CommRing k] [Group G]
    (R : Type _) [Semiring R] [Algebra k R]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    (LinearMap.baseChange k R).map
      (groupHomology.δ hX (n + 1) n rfl) =
    groupHomology.δ
      (k := R) (G := G)
      (X := X.map (Rep.baseChange k R)) (n + 1) n rfl := by
  sorry

lemma groupHomology.δ_comm_with_tower_of_rings
    {k k' G : Type _} [CommRing k] [CommRing k'] [Algebra k k']
    [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    _root_.map
      (groupHomology.δ hX (n + 1) n rfl) =
    groupHomology.δ
      (k := k') (G := G)
      (X := X.map (Rep.restrictScalars k k')) (n + 1) n rfl := by
  sorry

lemma groupHomology.δ_comp_H0_isZero_of_contractible
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (hcont : ∀ n, IsContractible ((inhomogeneousChains X.X₁).X n)) :
    groupHomology.δ hX 1 0 rfl = 0 := by
  sorry

lemma groupHomology.δ1_apply_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) :
    groupHomology.δ hX 2 1 rfl 0 = 0 := by
  sorry

lemma groupHomology.δ0_apply_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) :
    groupHomology.δ hX 1 0 rfl 0 = 0 := by
  sorry

lemma groupHomology.δ_eq_δ_of_isomorphic_sequences
    {k G : Type _} [CommRing k] [Group G]
    {X Y : ShortComplex (Rep k G)}
    (hX : ShortExact X) (hY : ShortExact Y)
    (φ₁ : X.X₁ ≅ Y.X₁) (φ₂ : X.X₂ ≅ Y.X₂) (φ₃ : X.X₃ ≅ Y.X₃)
    (hf : φ₁.hom ≫ Y.f = X.f ≫ φ₂.hom)
    (hg : φ₂.hom ≫ Y.g = X.g ≫ φ₃.hom)
    (n : ℕ) :
    groupHomology.δ hX (n + 1) n rfl =
      groupHomology.map (MonoidHom.id G) φ₃.inv (n + 1) ≫
      groupHomology.δ hY (n + 1) n rfl ≫
      groupHomology.map (MonoidHom.id G) φ₁.hom n := by
  sorry

lemma groupHomology.δ_strict_mono_of_middle_vanishing
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ)
    (hmid : groupHomology X.X₂ (n + 1) = 0) :
    Function.Injective (groupHomology.δ hX (n + 1) n rfl) := by
  sorry

lemma groupHomology.δ_strict_epi_of_middle_vanishing
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ)
    (hmid : groupHomology X.X₂ n = 0) :
    Function.Surjective (groupHomology.δ hX (n + 1) n rfl) := by
  sorry

lemma groupHomology.δ_eq_comp_of_cyclesQuot
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ) :
    groupHomology.δ hX (n + 1) n rfl =
      _ := by
  sorry

lemma groupHomology.δ_is_linear
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ) :
    IsLinearMap k
      (groupHomology.δ hX (n + 1) n rfl) := by
  sorry

lemma groupHomology.δ_compat_with_change_of_group
    {k G H : Type _} [CommRing k] [Group G] [Group H]
    (φ : G →* H)
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ) :
    groupHomology.map φ (𝟙 _) (n + 1) ≫
      groupHomology.δ
        (X := X.map (Rep.map φ)) (k := k) (G := H)
        (by admit : ShortExact _) (n + 1) n rfl =
    groupHomology.δ hX (n + 1) n rfl ≫
      groupHomology.map φ (𝟙 _) n := by
  sorry

lemma groupHomology.δ_compat_with_change_of_ring
    {k k' G : Type _} [CommRing k] [CommRing k']
    [Algebra k k'] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X) (n : ℕ) :
    _ := by
  sorry

lemma groupHomology.δ_H0_injective_of_f_mono
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X)
    (hf : Mono X.f) :
    Function.Injective (groupHomology.δ hX 1 0 rfl) := by
  sorry

lemma groupHomology.δ_H1_surjective_of_g_epi
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X)
    (hg : Epi X.g) :
    Function.Surjective (groupHomology.δ hX 2 1 rfl) := by
  sorry

lemma groupHomology.δ_comp_H0_of_H1_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X)
    (hH1 : groupHomology X.X₁ 1 = 0) :
    groupHomology.δ hX 1 0 rfl =
      0 := by
  sorry

lemma groupHomology.δ_comp_H1_of_H2_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X)
    (hH2 : groupHomology X.X₁ 2 = 0) :
    groupHomology.δ hX 2 1 rfl =
      0 := by
  sorry

lemma groupHomology.inhomogeneousChains_eval_zero
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) :
    ((inhomogeneousChains M).X 0) ≅ M.1 := by
  sorry

lemma groupHomology.inhomogeneousChains_eval_one
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) :
    ((inhomogeneousChains M).X 1) ≅ (Fin 1 → G) →₀ M.1 := by
  sorry

lemma groupHomology.inhomogeneousChains_eval_two
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) :
    ((inhomogeneousChains M).X 2) ≅ (Fin 2 → G) →₀ M.1 := by
  sorry

lemma groupHomology.differential_square_zero
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) (n : ℕ) :
    (inhomogeneousChains M).d (n + 2) (n + 1) ≫
      (inhomogeneousChains M).d (n + 1) n = 0 := by
  sorry

lemma groupHomology.differential_comp_zero_left
    {k G : Type _} [CommRing k] [Group G]
    (M : Rep k G) (n : ℕ) :
    (inhomogeneousChains M).d (n + 1) n ≫
      (inhomogeneousChains M).d n (n - 1) = 0 := by
  sorry

lemma groupHomology.functor_exact_preserves_shortExact
    {k G : Type _} [CommRing k] [Group G]
    (F : Rep k G ⥤ Rep k G)
    [F.PreservesFiniteLimits] [F.PreservesFiniteColimits]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X) :
    ShortExact (X.map F) := by
  sorry

lemma groupHomology.functor_exact_δ_natural
    {k G : Type _} [CommRing k] [Group G]
    (F : Rep k G ⥤ Rep k G)
    [F.PreservesFiniteLimits] [F.PreservesFiniteColimits]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    groupHomology.δ (X := X.map F)
      (by
        have := hX
        admit : ShortExact (X.map F))
      (n + 1) n rfl =
    groupHomology.map (MonoidHom.id G)
      ((HomologicalComplex.eval _ _ n).map
        (ShortComplex.map_f F X)) (n) := by
  sorry

lemma groupHomology.δ_iterated_zero
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) (n : ℕ) :
    groupHomology.δ hX (n + 2) (n + 1) rfl ≫
      groupHomology.δ hX (n + 1) n rfl = 0 := by
  sorry

lemma groupHomology.δ_exact_triple_with_maps
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    Exact
      (groupHomology.map (MonoidHom.id G) X.g (n + 1))
      (groupHomology.δ hX (n + 1) n rfl) := by
  sorry

lemma groupHomology.δ_exact_triple_with_maps₂
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X)
    (n : ℕ) :
    Exact
      (groupHomology.δ hX (n + 1) n rfl)
      (groupHomology.map (MonoidHom.id G) X.f n) := by
  sorry

lemma groupHomology.H0_of_exact_sequence
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) :
    groupHomology X.X₂ 0 ≅
      (groupHomology X.X₁ 0 ⟶ groupHomology X.X₃ 0).cokernel := by
  sorry

lemma groupHomology.H1_of_exact_sequence
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)} (hX : ShortExact X) :
    groupHomology X.X₂ 1 ≅
      (groupHomology X.X₁ 1 ⟶ groupHomology X.X₃ 1).kernel := by
  sorry

lemma groupHomology.δ0_identify_with_coinvariants
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) :
    _ := by
  sorry

lemma groupHomology.δ1_identify_with_abelianization
    {k G : Type _} [CommRing k] [Group G]
    {X : ShortComplex (Rep k G)}
    (hX : ShortExact X) :
    _ := by
  sorry