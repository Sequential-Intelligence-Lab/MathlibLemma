import Mathlib

lemma Rep.Tor_obj_trivial_self (k G : Type*) [CommRing k] [Group G] (n : ℕ) :
    ((Rep.Tor k G n).obj (Rep.trivial k G k)).obj (Rep.trivial k G k) ≅
      (ModuleCat.of k (LinearMap.range (LinearMap.id : k →ₗ[k] k))) := by
  sorry

lemma Rep.Tor_obj_zero_left (k G : Type*) [CommRing k] [Group G]
    (n : ℕ) (X : Rep k G) :
    ((Rep.Tor k G n).obj (0 : Rep k G)).obj X ≅ 0 := by
  sorry

lemma Rep.Tor_obj_zero_right (k G : Type*) [CommRing k] [Group G]
    (n : ℕ) (X : Rep k G) :
    ((Rep.Tor k G n).obj X).obj (0 : Rep k G) ≅ 0 := by
  sorry

lemma Rep.Tor_map_iso_left (k G : Type*) [CommRing k] [Group G]
    (n : ℕ) {X X' : Rep k G} (e : X ≅ X') :
    (Rep.Tor k G n).map e.hom = (Rep.Tor k G n).map e.inv ≫
      (Rep.Tor k G n).map e.hom ≫
      (Rep.Tor k G n).map e.inv := by
  sorry

lemma Rep.Tor_map_iso_right (k G : Type*) [CommRing k] [Group G]
    (n : ℕ) (X : Rep k G) {Y Y' : Rep k G} (e : Y ≅ Y') :
    NatTrans.app ((Rep.Tor k G n).map (𝟙 X)) Y ≫
      ((Rep.Tor k G n).obj X).map e.hom =
      ((Rep.Tor k G n).obj X).map e.inv ≫
      ((Rep.Tor k G n).obj X).map e.hom ≫
      ((Rep.Tor k G n).obj X).map e.inv := by
  sorry

lemma Rep.Tor_succ_of_projective_left
    (k G : Type*) [CommRing k] [Group G]
    (X Y : Rep k G) [Projective X] (n : ℕ) :
    IsZero (((Rep.Tor k G (n + 1)).obj X).obj Y) := by
  sorry

lemma Rep.Tor_zero_is_coinvariantsTensor
    (k G : Type*) [CommRing k] [Group G]
    (X Y : Rep k G) :
    ((Rep.Tor k G 0).obj X).obj Y ≅
      (Rep.coinvariantsTensor k G).obj X.obj Y := by
  sorry

lemma Rep.Tor_succ_eq_ker_coker
    (k G : Type*) [CommRing k] [Group G]
    (X Y : Rep k G) (n : ℕ) :
    Nonempty (ShortExact
      (((Rep.Tor k G (n + 1)).obj X).obj Y)
      (((Rep.Tor k G n).obj X).obj Y)
      (((Rep.Tor k G n).obj X).obj Y)) := by
  sorry

lemma Rep.Tor_symm_of_trivial_action
    (k G : Type*) [CommRing k] [Group G]
    (n : ℕ) (X Y : Rep k G)
    (hX : ∀ g, X.ρ g = 𝟙 _) (hY : ∀ g, Y.ρ g = 𝟙 _) :
    ((Rep.Tor k G n).obj X).obj Y ≅
      ((Rep.Tor k G n).obj Y).obj X := by
  sorry

lemma Rep.Tor_map_monoidal_whisker
    (k G : Type*) [CommRing k] [Group G] (n : ℕ)
    {X₁ X₂ Y₁ Y₂ : Rep k G}
    (f : X₁ ⟶ X₂) (g : Y₁ ⟶ Y₂) :
    ((Rep.coinvariantsTensor k G).map f).leftDerived n.app Y₁ ≫
      (((Rep.Tor k G n).obj X₂).map g) =
      ((Rep.Tor k G n).map f).app Y₁ ≫
        (((Rep.Tor k G n).obj X₂).map g) := by
  sorry

lemma Rep.torIso_naturality_left
    (k G : Type*) [CommRing k] [Group G]
    {A A' B : Rep k G}
    (P : ProjectiveResolution B) (n : ℕ)
    (f : A ⟶ A') :
    ((Rep.torIso (k:=k) (G:=G) A P n).hom ≫
      (P.complex.coinvariantsTensorObj A).homologyFunctor.map
        ((HomologicalComplex.Hom.sqToHom _ _).app _)) =
    (((Rep.Tor k G n).map f).app B) ≫
      (Rep.torIso (k:=k) (G:=G) A' P n).hom := by
  sorry

lemma Rep.torIso_naturality_right
    (k G : Type*) [CommRing k] [Group G]
    (A B B' : Rep k G)
    (P : ProjectiveResolution B)
    (P' : ProjectiveResolution B') (n : ℕ)
    (f : B ⟶ B') :
    _root_.True := by
  -- placeholder for a naturality square in the second argument
  trivial

lemma HomologicalComplex.coinvariantsTensorObj_d
    {k G : Type*} [CommRing k] [Group G]
    {α : Type*} [AddRightCancelSemigroup α] [One α]
    (A : Rep k G) (P : ChainComplex (Rep k G) α)
    (i j : α) :
    (HomologicalComplex.coinvariantsTensorObj (k:=k) (G:=G) A P).d i j =
      ((Rep.coinvariantsTensor k G).obj A).map (P.d i j) := by
  sorry

lemma HomologicalComplex.coinvariantsTensorObj_X
    {k G : Type*} [CommRing k] [Group G]
    {α : Type*} [AddRightCancelSemigroup α] [One α]
    (A : Rep k G) (P : ChainComplex (Rep k G) α)
    (i : α) :
    (HomologicalComplex.coinvariantsTensorObj (k:=k) (G:=G) A P).X i ≅
      ((Rep.coinvariantsTensor k G).obj A).obj (P.X i) := by
  sorry

lemma HomologicalComplex.coinvariantsTensorObj_exact_of_exact
    {k G : Type*} [CommRing k] [Group G]
    {α : Type*} [AddRightCancelSemigroup α] [One α]
    (A : Rep k G) (P : ChainComplex (Rep k G) α)
    (i j k' : α)
    (h : P.ExactTriple i j k') :
    (HomologicalComplex.coinvariantsTensorObj (k:=k) (G:=G) A P).ExactTriple i j k' := by
  sorry

lemma HomologicalComplex.coinvariantsTensorObj_homology
    {k G : Type*} [CommRing k] [Group G]
    {α : Type*} [AddRightCancelSemigroup α] [One α]
    (A : Rep k G) (P : ChainComplex (Rep k G) α)
    (n : α) :
    (HomologicalComplex.coinvariantsTensorObj (k:=k) (G:=G) A P).homology n ≅
      ((Rep.coinvariantsTensor k G).obj A).obj (P.homology n) := by
  sorry

lemma groupHomology.inhomogeneousChains_X_zero
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).X 0 ≅
      ModuleCat.of k (A) := by
  sorry

lemma groupHomology.inhomogeneousChains_X_succ
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).X (n+1) ≅
      ModuleCat.of k ((Fin (n+1) → G) →₀ A) := by
  sorry

lemma groupHomology.inhomogeneousChains_d_zero
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).d 1 0 =
      groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A 0 := by
  sorry

lemma groupHomology.inhomogeneousChains.d_mono
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    Function.Injective fun x =>
      groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A n x := by
  sorry

lemma groupHomology.inhomogeneousChains.d_surj_of_nontrivial
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) [Nontrivial G] (n : ℕ) :
    Function.Surjective fun x =>
      groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A n x := by
  sorry

lemma groupHomology.inhomogeneousChainsIso_naturality
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    {A A' : Rep k G} (f : A ⟶ A') :
    (groupHomology.inhomogeneousChainsIso (k:=k) (G:=G) A).hom ≫
      ((barComplex k G).coinvariantsTensorObj A).map
        ((barComplex k G).map f) =
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).map
      (ModuleCat.ofHom (LinearMap.comp _ _)) ≫
      (groupHomology.inhomogeneousChainsIso (k:=k) (G:=G) A').hom := by
  sorry

lemma groupHomology.inhomogeneousChainsIso_homology
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ) :
    (groupHomology.inhomogeneousChainsIso (k:=k) (G:=G) A).homologyIso n =
      groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n := by
  sorry

lemma groupHomology.inhomogeneousChains_iso_bar_homotopy
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) :
    Nonempty (HomotopyEquiv
      (groupHomology.inhomogeneousChains (k:=k) (G:=G) A)
      ((barComplex k G).coinvariantsTensorObj A)) := by
  sorry

lemma groupHomology.cycles_iso_kernel
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.cycles (k:=k) (G:=G) A n ≅
      Kernel ((groupHomology.inhomogeneousChains (k:=k) (G:=G) A).d (n+1) n) := by
  sorry

lemma groupHomology.boundaries_iso_image
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).boundaries n ≅
      Image ((groupHomology.inhomogeneousChains (k:=k) (G:=G) A).d n (n-1)) := by
  sorry

lemma groupHomology.groupHomology_zero_eq_coinvariants
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    groupHomology.groupHomology (k:=k) (G:=G) A 0 ≅
      (Rep.coinvariantsTensor k G).obj A.obj (Rep.trivial k G k) := by
  sorry

lemma groupHomology.groupHomology_one_exact_sequence
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    Nonempty (ShortExact
      (groupHomology.groupHomology (k:=k) (G:=G) A 1)
      (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).X 1
      (groupHomology.groupHomology (k:=k) (G:=G) A 0)) := by
  sorry

lemma groupHomology.groupHomology_of_trivial_G
    {k G : Type*} [CommRing k] [Group G] [Subsingleton G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      (if n = 0 then ModuleCat.of k A else 0) := by
  sorry

lemma groupHomology.groupHomology_of_trivial_rep
    {k G : Type*} [CommRing k] [Group G]
    (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (Rep.trivial k G k) n ≅
      (Tor (ModuleCat.of k k) n) := by
  sorry

lemma groupHomology.groupHomology_isoTor_naturality
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    {A A' : Rep k G} (f : A ⟶ A') (n : ℕ) :
    (groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n).hom ≫
      (((Rep.Tor k G n).map f).app (Rep.trivial k G k)) =
    (groupHomology.map (k:=k) (G:=G) f n) ≫
      (groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A' n).hom := by
  sorry

lemma groupHomology.groupHomologyIso_naturality_resolution
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ)
    (P Q : ProjectiveResolution (Rep.trivial k G k))
    (f : P ⟶ Q) :
    (groupHomology.groupHomologyIso (k:=k) (G:=G) A n P).hom ≫
      ((Q.complex.coinvariantsTensorObj A).homologyFunctor.map
        ((HomologicalComplex.Hom.sqToHom f).app _)) =
    (groupHomology.groupHomologyIso (k:=k) (G:=G) A n Q).hom := by
  sorry

lemma groupHomology.groupHomology_add_truncation
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (m n : ℕ) :
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).truncateAbove (m+n) ≅
      (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).truncateAbove m := by
  sorry

lemma groupHomology.cycles_map_injective
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B)
    (n : ℕ) (hf : Function.Injective f) :
    Function.Injective
      (groupHomology.cycles (k:=k) (G:=G) A n ⟶ groupHomology.cycles (k:=k) (G:=G) B n) := by
  sorry

lemma groupHomology.groupHomology_map_injective
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B) (n : ℕ)
    (hf : Function.Injective f) :
    Function.Injective (groupHomology.map (k:=k) (G:=G) f n) := by
  sorry

lemma groupHomology.groupHomology_map_surjective
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (f : A ⟶ B) (n : ℕ)
    (hf : Function.Surjective f) :
    Function.Surjective (groupHomology.map (k:=k) (G:=G) f n) := by
  sorry

lemma groupHomology.groupHomology_of_finite_group
    {k G : Type*} [CommRing k] [Group G] [Fintype G]
    [NoZeroDivisors k]
    (A : Rep k G) (n : ℕ) :
    Module.Free k (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry

lemma groupHomology.groupHomology_tensor_with_scalar
    {k k' G : Type*} [CommRing k] [CommRing k'] [Group G]
    [Algebra k k']
    (A : Rep k G) (n : ℕ) :
    (groupHomology.groupHomology (k:=k) (G:=G) A n) ⊗[k] k' ≅
      groupHomology.groupHomology (k:=k') (G:=G) (A.baseChange k') n := by
  sorry

lemma groupHomology.groupHomology_iso_of_equiv_group
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (e : G ≃ H) (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      groupHomology.groupHomology (k:=k) (G:=H) (A.restrict e) n := by
  sorry

lemma groupHomology.groupHomology_of_product_group
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (A : Rep k (G × H)) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G×H) A n ≅
      ⨁ (i+j = n), groupHomology.groupHomology (k:=k) (G:=G) (A.restrict _) i ⊗[k]
        groupHomology.groupHomology (k:=k) (G:=H) (A.restrict _) j := by
  sorry

lemma groupHomology.groupHomology_of_subgroup
    {k G : Type*} [CommRing k] [Group G]
    (H : Subgroup G) (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=H) (A.restrictSubgroup H) n ≅
      groupHomology.groupHomology (k:=k) (G:=G) A n := by
  sorry

lemma groupHomology.groupHomology.map_trivial_to_regular
    {k G : Type*} [CommRing k] [Group G]
    (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (Rep.trivial k G k) n ⟶
      groupHomology.groupHomology (k:=k) (G:=G) (Rep.regular k G) n := by
  sorry

lemma groupHomology.groupHomology.splitting_of_semisimple
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) [IsSemisimple (Rep k G)] (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      DirectSum (λ i : ℕ, groupHomology.groupHomology (k:=k) (G:=G) (A ⟦i⟧) n) := by
  sorry

lemma groupHomology.groupHomology_additive_in_rep
    {k G : Type*} [CommRing k] [Group G]
    (A B : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (A ⊞ B) n ≅
      groupHomology.groupHomology (k:=k) (G:=G) A n ⊞
      groupHomology.groupHomology (k:=k) (G:=G) B n := by
  sorry

lemma groupHomology.groupHomology_exact_seq_short
    {k G : Type*} [CommRing k] [Group G]
    {A B C : Rep k G} (f : A ⟶ B) (g : B ⟶ C)
    (hfg : f ≫ g = 0) (h : ShortExact f g) (n : ℕ) :
    Nonempty (LongExactSequence
      (fun n => groupHomology.groupHomology (k:=k) (G:=G) A n)
      (fun n => groupHomology.groupHomology (k:=k) (G:=G) B n)
      (fun n => groupHomology.groupHomology (k:=k) (G:=G) C n)) := by
  sorry

lemma groupHomology.groupHomology_of_free_rep_vanishes_high
    {k G : Type*} [CommRing k] [Group G] [Fintype G]
    (A : Rep k G) [Projective A]
    (n : ℕ) (hn : 1 < n) :
    IsZero (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry

lemma groupHomology.groupHomologyIso_of_homotopyEquiv
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    {C D : ChainComplex (ModuleCat k) ℕ}
    (hC : C ≃ᴴ D)
    (eC : C ≅ groupHomology.inhomogeneousChains (k:=k) (G:=G) A) :
    groupHomology.groupHomology (k:=k) (G:=G) A ≅
      D.homologyFunctor.obj := by
  sorry

lemma groupHomology.groupHomologyIsoTor_of_bar_resolution
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n =
      groupHomology.groupHomologyIso (k:=k) (G:=G) A n (barResolution k G) := by
  sorry

lemma groupHomology.groupHomologyIsoTor_comp_torIso
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ)
    (P : ProjectiveResolution (Rep.trivial k G k)) :
    groupHomology.groupHomologyIso (k:=k) (G:=G) A n P =
      groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n ≪≫
        Rep.torIso (k:=k) (G:=G) A P n := by
  sorry

lemma groupHomology.isZero_groupHomology_of_contractible_chains
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (h : ∀ n, ∃ (s : (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).X n ⟶
      (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).X (n+1)),
      (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).d (n+1) n ≫ s +
        s ≫ (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).d n (n-1) =
      𝟙 _) :
    ∀ n, IsZero (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry

lemma groupHomology.groupHomologyIso_of_quasiIso_chains
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (C : ChainComplex (ModuleCat k) ℕ)
    (f : groupHomology.inhomogeneousChains (k:=k) (G:=G) A ⟶ C)
    (hf : QuasiIso f) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅ C.homology n := by
  sorry

lemma groupHomology.groupHomology_zero_of_split_complex
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (h : ∀ n, ∃ s,
      (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).d (n+1) n ≫ s =
      𝟙 _) (n : ℕ) :
    IsZero (groupHomology.groupHomology (k:=k) (G:=G) A (n+1)) := by
  sorry

lemma groupHomology.groupHomology_shift_iso
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n m : ℕ) :
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).homology (n+m) ≅
      ((groupHomology.inhomogeneousChains (k:=k) (G:=G) A)⟦m⟧).homology n := by
  sorry

lemma groupHomology.groupHomology_of_abbrev_complex
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (C : ChainComplex (ModuleCat k) ℕ)
    (e : C ≅ groupHomology.inhomogeneousChains (k:=k) (G:=G) A)
    (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅ C.homology n := by
  sorry

lemma groupHomology.groupHomologyIso_of_isoRep
    {k G : Type*} [CommRing k] [Group G]
    {A B : Rep k G} (e : A ≅ B) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      groupHomology.groupHomology (k:=k) (G:=G) B n := by
  sorry

lemma groupHomology.groupHomologyIso_of_isomorphic_bar_complexes
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G)
    (e : barComplex k G ≅ barComplex k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      (e.homological_complex.coinvariantsTensorObj A).homology n := by
  sorry

lemma groupHomology.groupHomologyIso_of_reindex
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      ((groupHomology.inhomogeneousChains (k:=k) (G:=G) A).reindex
        (RelIso.totalLexNatIso)).homology n := by
  sorry

lemma groupHomology.groupHomology_monotone_in_degree
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) :
    MonoidHomClass (fun n : ℕ => groupHomology.groupHomology (k:=k) (G:=G) A n)
      (End (ModuleCat k)) := by
  sorry

lemma groupHomology.groupHomology_strict_mono_of_nontrivial
    {k G : Type*} [CommRing k] [Group G] [Nontrivial G]
    (A : Rep k G) :
    StrictMono (fun n => Module.rank k (groupHomology.groupHomology (k:=k) (G:=G) A n)) := by
  sorry

lemma groupHomology.groupHomology_zero_of_injective_action
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (hρ : ∀ g, Function.Injective (A.ρ g)) (n : ℕ) (hn : n > 0) :
    IsZero (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry

lemma groupHomology.groupHomology_nontrivial_of_nontrivial_action
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (g : G) (hg : A.ρ g ≠ 𝟙 _) :
    Nonempty (Σ n, Nonempty (groupHomology.groupHomology (k:=k) (G:=G) A n)) := by
  sorry

lemma groupHomology.groupHomology_trivial_of_nilpotent_action
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (hρ : ∀ g, IsNilpotent (A.ρ g)) (n : ℕ) :
    IsNilpotent (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry

lemma groupHomology.groupHomology_commutes_directLimit
    {k G : Type*} [CommRing k] [Group G]
    (F : ℕ ⥤ Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (colimit F) n ≅
      colimit (F ⋙ (groupHomology.groupHomology (k:=k) (G:=G) · n)) := by
  sorry

lemma groupHomology.groupHomology_commutes_inverseLimit
    {k G : Type*} [CommRing k] [Group G]
    (F : ℕᵒᵖ ⥤ Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (limit F) n ≅
      limit (F ⋙ (groupHomology.groupHomology (k:=k) (G:=G) · n)) := by
  sorry

lemma groupHomology.groupHomology_exact_of_exact_functor
    {k G : Type*} [CommRing k] [Group G]
    (F : Rep k G ⥤ Rep k G)
    (hF : ∀ {X Y}, Mono (F.map _) → Exact (F.map _) (F.map _))
    (A : Rep k G) (n : ℕ) :
    IsExact (groupHomology.map (k:=k) (G:=G) (F.map (𝟙 A)) n)
      (groupHomology.map (k:=k) (G:=G) (F.map (𝟙 A)) (n+1)) := by
  sorry

lemma groupHomology.groupHomologyIsoTensorTrivial
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (A ⊗ Rep.trivial k G k) n ≅
      groupHomology.groupHomology (k:=k) (G:=G) A n := by
  sorry

lemma groupHomology.groupHomology_of_induced_rep
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (φ : H →* G) (A : Rep k H) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=H) A n ≅
      groupHomology.groupHomology (k:=k) (G:=G) (A.induce φ) n := by
  sorry

lemma groupHomology.groupHomology_of_restricted_rep
    {k G H : Type*} [CommRing k] [Group G] [Group H]
    (φ : H →* G) (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=H) (A.restrict φ) n ≅
      groupHomology.groupHomology (k:=k) (G:=G) A n := by
  sorry

lemma groupHomology.groupHomologyIso_of_equiv_ring
    {k k' G : Type*} [CommRing k] [CommRing k'] [Group G]
    (e : k ≃+* k') (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ⊗[k] k' ≅
      groupHomology.groupHomology (k:=k') (G:=G) (A.baseChange k') n := by
  sorry

lemma groupHomology.inhomogeneousChains.d_eq_zero_of_trivial_action
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (h : ∀ g, A.ρ g = 𝟙 _) (n : ℕ) :
    groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A n = 0 := by
  sorry

lemma groupHomology.inhomogeneousChains.d_square_zero'
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A (n+1) ≫
      groupHomology.inhomogeneousChains.d (k:=k) (G:=G) A n = 0 := by
  sorry

lemma groupHomology.cyclesMk_injective
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G)
    (m n : ℕ) (h : (ComplexShape.down ℕ).next m = n) :
    Function.Injective
      (groupHomology.cyclesMk (k:=k) (G:=G) A m n h) := by
  sorry

lemma groupHomology.iCycles_injective
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    Function.Injective (groupHomology.iCycles (k:=k) (G:=G) A n) := by
  sorry

lemma groupHomology.toCycles_surjective
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (i j : ℕ) :
    Function.Surjective (groupHomology.toCycles (k:=k) (G:=G) A i j) := by
  sorry

lemma groupHomology.groupHomologyπ_naturality
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    (groupHomology.iCycles (k:=k) (G:=G) A n) ≫
      (groupHomology.groupHomology.π (k:=k) (G:=G) A n) =
    (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).homologyπ n := by
  sorry

lemma groupHomology.groupHomology_induction_on'
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ)
    {C : groupHomology.groupHomology (k:=k) (G:=G) A n → Prop}
    (h0 : ∀ x, C (groupHomology.groupHomology.π (k:=k) (G:=G) A n x))
    (x : groupHomology.groupHomology (k:=k) (G:=G) A n) :
    C x := by
  sorry

lemma groupHomology.groupHomologyπ_epi
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    Epi (groupHomology.groupHomology.π (k:=k) (G:=G) A n) := by
  sorry

lemma groupHomology.groupHomologyπ_kernel
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    Kernel (groupHomology.groupHomology.π (k:=k) (G:=G) A n) ≅
      (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).boundaries n := by
  sorry

lemma groupHomology.groupHomology_iso_quot_cycles_boundaries
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      (groupHomology.cycles (k:=k) (G:=G) A n ⧸
        (groupHomology.inhomogeneousChains (k:=k) (G:=G) A).boundaries n) := by
  sorry

lemma groupHomology.groupHomologyIsoTor_zero
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) :
    groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A 0 =
      (Rep.torIso (k:=k) (G:=G) A (barResolution k G) 0).symm := by
  sorry

lemma groupHomology.groupHomologyIsoTor_succ_exact
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ) :
    Exact
      (groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A (n+1)).hom
      (groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n).hom := by
  sorry

lemma groupHomology.isZero_groupHomology_all_of_projective_trivial
    {k G : Type*} [CommRing k] [Group G]
    [Projective (Rep.trivial k G k)] (A : Rep k G) (n : ℕ) (hn : n ≥ 1) :
    IsZero (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry

lemma groupHomology.groupHomology_of_directSum
    {k G : Type*} [CommRing k] [Group G]
    (ι : Type*) (A : ι → Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (DirectSum fun i => A i) n ≅
      DirectSum fun i => groupHomology.groupHomology (k:=k) (G:=G) (A i) n := by
  sorry

lemma groupHomology.groupHomology_of_pi
    {k G : Type*} [CommRing k] [Group G]
    (ι : Type*) (A : ι → Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (⨁ i, A i) n ≅
      ⨁ i, groupHomology.groupHomology (k:=k) (G:=G) (A i) n := by
  sorry

lemma groupHomology.groupHomology_of_dual_rep
    {k G : Type*} [CommRing k] [Group G]
    [IsROrC k]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A.dual n ≅
      (groupHomology.groupHomology (k:=k) (G:=G) A n)ᵐᵒᵖ := by
  sorry

lemma groupHomology.groupHomology_of_op_group
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k Gᵐᵒᵖ) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=Gᵐᵒᵖ) A n ≅
      groupHomology.groupHomology (k:=k) (G:=G) (A.restrict _) n := by
  sorry

lemma groupHomology.groupHomology_of_center_trivial_action
    {k G : Type*} [CommRing k] [Group G]
    (A : Rep k G) (n : ℕ)
    (h : ∀ z : Subsemiring.center (MonoidAlgebra k G), A.ρ _ = 𝟙 _) :
    IsCentral (groupHomology.groupHomology (k:=k) (G:=G) A n) := by
  sorry

lemma groupHomology.groupHomology_isoHomology_coinvariantsTensorBar
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) A n ≅
      ((barComplex k G).coinvariantsTensorObj A).homology n := by
  sorry

lemma groupHomology.groupHomologyIsoTor_functorial_in_n
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) :
    ∀ (m n : ℕ) (h : m ≤ n),
      groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A m ≪≫
        groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n = Iso.refl _ := by
  sorry

lemma groupHomology.groupHomologyIsoTor_congr
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    {A B : Rep k G} (e : A ≅ B) (n : ℕ) :
    groupHomology.groupHomologyIsoTor (k:=k) (G:=G) A n ≪≫
      (((Rep.Tor k G n).map e.hom).app (Rep.trivial k G k)) =
    groupHomology.groupHomologyIsoTor (k:=k) (G:=G) B n := by
  sorry

lemma groupHomology.groupHomologyIsoTensorTor
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) (B : Rep k G) (n : ℕ) :
    groupHomology.groupHomology (k:=k) (G:=G) (A ⊗ B) n ≅
      ((Rep.Tor k G n).obj A).obj B := by
  sorry

lemma groupHomology.groupHomologyIsoTor_longExact_sequence
    {k G : Type*} [CommRing k] [Group G] [DecidableEq G]
    (A : Rep k G) :
    Nonempty (LongExactSequence
      (fun n => groupHomology.groupHomology (k:=k) (G:=G) A n)
      (fun n => ((Rep.Tor k G n).obj A).obj (Rep.trivial k G k))
      (fun n => 0)) := by
  sorry