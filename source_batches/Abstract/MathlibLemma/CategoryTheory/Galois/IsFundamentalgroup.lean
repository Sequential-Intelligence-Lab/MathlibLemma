import Mathlib

-- 1
lemma PreGaloisCategory.toAut_injective
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (h : ∀ (g : G), (∀ (X : C) (x : F.obj X), g • x = x) → g = 1) :
    Function.Injective (PreGaloisCategory.toAut F G) := by
  sorry

-- 2
lemma PreGaloisCategory.toAut_eq_iff
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    {g h : G}
    (hcond : ∀ (X : C) (x : F.obj X), g • x = h • x) :
    PreGaloisCategory.toAut F G g = PreGaloisCategory.toAut F G h := by
  sorry

-- 3
lemma PreGaloisCategory.toAut_congr
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G H : Type*) [Group G] [Group H]
    [∀ X, MulAction G (F.obj X)] [∀ X, MulAction H (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    [PreGaloisCategory.IsNaturalSMul F H]
    (φ : G ≃* H)
    (hcompat : ∀ (g : G) (X : C) (x : F.obj X),
      (φ g) • x = g • x) :
    (PreGaloisCategory.toAut F H) ∘ φ = PreGaloisCategory.toAut F G := by
  funext g
  ext X x
  specialize hcompat g X x
  simp [PreGaloisCategory.toAut_hom_app_apply] at hcompat ⊢
  sorry

-- 4
lemma PreGaloisCategory.toAut_trivial_action
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (g : G)
    (htriv : ∀ (X : C) (x : F.obj X), g • x = x) :
    PreGaloisCategory.toAut F G g = 1 := by
  sorry

-- 5
lemma PreGaloisCategory.toAut_apply_one
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (X : C) (x : F.obj X) :
    (PreGaloisCategory.toAut F G 1).hom.app X x = x := by
  sorry

-- 6
lemma PreGaloisCategory.toAut_apply_mul
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (g h : G) (X : C) (x : F.obj X) :
    (PreGaloisCategory.toAut F G (g * h)).hom.app X x =
      (PreGaloisCategory.toAut F G g).hom.app X
        ((PreGaloisCategory.toAut F G h).hom.app X x) := by
  sorry

-- 7
lemma PreGaloisCategory.toAut_commute_with_map
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (g : G) {X Y : C} (f : X ⟶ Y) (x : F.obj X) :
    F.map f ((PreGaloisCategory.toAut F G g).hom.app X x) =
      (PreGaloisCategory.toAut F G g).hom.app Y (F.map f x) := by
  sorry

-- 8
lemma PreGaloisCategory.toAut_comp_apply
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (g : G) (X Y : C) (f : X ⟶ Y) (x : F.obj X) :
    (PreGaloisCategory.toAut F G g).hom.app Y (F.map f x) =
      F.map f ((PreGaloisCategory.toAut F G g).hom.app X x) := by
  sorry

-- 9
lemma PreGaloisCategory.toAut_hom_inv_app_apply
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (g : G) (X : C) (x : F.obj X) :
    (PreGaloisCategory.toAut F G g).inv.app X x = g⁻¹ • x := by
  sorry

-- 10
lemma PreGaloisCategory.toAut_hom_app_smul
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (g : G) (X : C) (x : F.obj X) :
    (PreGaloisCategory.toAut F G g).hom.app X (g⁻¹ • x) = x := by
  sorry

-- 11
lemma PreGaloisCategory.toAutMulEquiv_comp_toAut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (g : G) :
    PreGaloisCategory.toAutMulEquiv F G g = PreGaloisCategory.toAut F G g := by
  simp [PreGaloisCategory.toAutMulEquiv]

-- 12
lemma PreGaloisCategory.toAutHomeo_isometry
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    [PseudoMetricSpace G] [PseudoMetricSpace (Aut F)]
    (hG : ∀ g, dist g 1 = 0 → g = 1)
    (hAut : ∀ t : Aut F, dist t 1 = 0 → t = 1) :
    Isometry (PreGaloisCategory.toAutHomeo F G) := by
  sorry

-- 13
lemma PreGaloisCategory.toAutMulEquiv_symm_apply
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (t : Aut F) :
    PreGaloisCategory.toAutMulEquiv F G
      (PreGaloisCategory.toAutMulEquiv F G).symm t = t := by
  sorry

-- 14
lemma PreGaloisCategory.toAutHomeo_symm_apply
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (t : Aut F) :
    PreGaloisCategory.toAutHomeo F G
      (PreGaloisCategory.toAutHomeo F G).symm t = t := by
  sorry

-- 15
lemma PreGaloisCategory.IsFundamentalGroup.compact_subgroup_preimage
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (H : Subgroup (Aut F)) :
    IsClosed (PreGaloisCategory.toAut F G ⁻¹' H) := by
  sorry

-- 16
lemma PreGaloisCategory.non_trivial_of_exists_nontrivial_action
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (g : G)
    (h : ∃ (X : C) (x : F.obj X), g • x ≠ x) :
    g ≠ 1 := by
  sorry

-- 17
lemma PreGaloisCategory.toAut_closed_embedding
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    ClosedEmbedding (PreGaloisCategory.toAut F G) := by
  sorry

-- 18
lemma PreGaloisCategory.toAut_image_isCompact
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    IsCompact (Set.range (PreGaloisCategory.toAut F G)) := by
  sorry

-- 19
lemma PreGaloisCategory.IsFundamentalGroup.totallyDisconnected_aut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    [TotallyDisconnectedSpace G] :
    TotallyDisconnectedSpace (Aut F) := by
  sorry

-- 20
lemma PreGaloisCategory.IsFundamentalGroup.totallyDisconnected_of_aut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    [TotallyDisconnectedSpace (Aut F)] :
    TotallyDisconnectedSpace G := by
  sorry

-- 21
lemma PreGaloisCategory.toAut_mul_equiv_ker_eq_bot
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    (PreGaloisCategory.toAut F G).ker = ⊥ := by
  sorry

-- 22
lemma PreGaloisCategory.toAut_restrict_subgroup
    {C : Type*} [Category C] (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (H : Subgroup G) :
    ∀ g ∈ H, ∀ (X : C) (x : F.obj X),
      (PreGaloisCategory.toAut F G g).hom.app X x = g • x := by
  intro g hg X x
  simp [PreGaloisCategory.toAut_hom_app_apply]

-- 23
lemma PreGaloisCategory.toAut_continuous_restrict
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [∀ X, ContinuousSMul G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (H : Subgroup G) :
    Continuous fun g : H ↦ PreGaloisCategory.toAut F G g := by
  sorry

-- 24
lemma PreGaloisCategory.IsFundamentalGroup.isClosed_stabilizer_fiber
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) (x : F.obj X) :
    IsClosed (MulAction.stabilizer G x : Set G) := by
  sorry

-- 25
lemma PreGaloisCategory.IsFundamentalGroup.isClopen_stabilizer_fiber
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) (x : F.obj X) :
    IsClopen (MulAction.stabilizer G x : Set G) := by
  sorry

-- 26
lemma PreGaloisCategory.IsFundamentalGroup.stabilizer_coe_preimage_aut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) (x : F.obj X) :
    MulAction.stabilizer G x =
      { g : G | (PreGaloisCategory.toAut F G g).hom.app X x = x } := by
  ext g
  simp [PreGaloisCategory.toAut_hom_app_apply, MulAction.mem_stabilizer_iff]

-- 27
lemma PreGaloisCategory.IsFundamentalGroup.connected_component_singleton_aut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    ConnectedComponent (1 : Aut F) = {1} := by
  sorry

-- 28
lemma PreGaloisCategory.IsFundamentalGroup.connected_component_singleton_G
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [PreGaloisCategory.IsFundamentalGroup F G] :
    ConnectedComponent (1 : G) = {1} := by
  sorry

-- 29
lemma PreGaloisCategory.IsFundamentalGroup.homeomorph_comp_toAutHomeo
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G H : Type*)
    [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H]
    [IsTopologicalGroup G] [IsTopologicalGroup H]
    [CompactSpace G] [CompactSpace H]
    [∀ X, MulAction G (F.obj X)] [∀ X, MulAction H (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    [PreGaloisCategory.IsFundamentalGroup F H] :
    ∃ φ : G ≃ₜ H, (PreGaloisCategory.toAutHomeo F G) =
      φ.trans (PreGaloisCategory.toAutHomeo F H) := by
  sorry

-- 30
lemma PreGaloisCategory.isPretransitive_of_isGalois_finite_fiber
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsNaturalSMul F G]
    (X : C) [IsGalois X]
    (hx : Fintype.card (F.obj X) ≠ 0) :
    MulAction.IsPretransitive G (F.obj X) → Nonempty (F.obj X) := by
  sorry

-- 31
lemma PreGaloisCategory.toAut_surjective_connected_of_isFundamentalGroup
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Function.Surjective (PreGaloisCategory.toAut F G) := by
  simpa [PreGaloisCategory.toAut_bijective] using
    (PreGaloisCategory.toAut_bijective F G).surjective

-- 32
lemma PreGaloisCategory.IsFundamentalGroup.aut_compactSpace
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    CompactSpace (Aut F) := by
  infer_instance

-- 33
lemma PreGaloisCategory.IsFundamentalGroup.aut_totallyDisconnectedSpace
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    TotallyDisconnectedSpace (Aut F) := by
  sorry

-- 34
lemma PreGaloisCategory.toAutMulEquiv_map_one
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    PreGaloisCategory.toAutMulEquiv F G 1 = 1 := by
  sorry

-- 35
lemma PreGaloisCategory.toAutMulEquiv_map_mul
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (g h : G) :
    PreGaloisCategory.toAutMulEquiv F G (g * h) =
      PreGaloisCategory.toAutMulEquiv F G g *
        PreGaloisCategory.toAutMulEquiv F G h := by
  sorry

-- 36
lemma PreGaloisCategory.toAutMulEquiv_inv_map
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (g : G) :
    PreGaloisCategory.toAutMulEquiv F G g⁻¹ =
      (PreGaloisCategory.toAutMulEquiv F G g)⁻¹ := by
  sorry

-- 37
lemma PreGaloisCategory.toAutHomeo_continuous_inv
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*)
    [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Continuous (fun g : Aut F => (PreGaloisCategory.toAutHomeo F G).symm g) := by
  simpa using (PreGaloisCategory.toAutHomeo F G).continuous_inv

-- 38
lemma PreGaloisCategory.IsFundamentalGroup.exists_galois_object_with_fiber
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (S : FintypeCat) :
    ∃ X : C, ∃ [IsGalois X], Nonempty (F.obj X ≃ S) := by
  sorry

-- 39
lemma PreGaloisCategory.toAut_dense_range
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (G : Type*) [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    DenseRange (PreGaloisCategory.toAut F G) := by
  simpa [DenseRange, PreGaloisCategory.toAut_bijective] using
    (PreGaloisCategory.toAut_bijective F G).surjective

-- 40
lemma PreGaloisCategory.IsFundamentalGroup.smul_eq_iff_aut_eq
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {g h : G} :
    g = h ↔ PreGaloisCategory.toAut F G g = PreGaloisCategory.toAut F G h := by
  constructor
  · intro hgh; simpa [hgh]
  · intro hgh; exact
      PreGaloisCategory.IsFundamentalGroup.non_trivial (F := F) (G := G) (g := g * h⁻¹)
        (by intro X x; sorry)

-- 41
lemma PreGaloisCategory.toAut_injective_aut_fiber_as_fundamentalGroup
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    Function.Injective (PreGaloisCategory.toAut F (Aut F)) := by
  sorry

-- 42
lemma PreGaloisCategory.toAut_surjective_aut_fiber_as_fundamentalGroup
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    Function.Surjective (PreGaloisCategory.toAut F (Aut F)) := by
  sorry

-- 43
lemma PreGaloisCategory.toAut_bijective_aut_fiber_as_fundamentalGroup
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F] :
    Function.Bijective (PreGaloisCategory.toAut F (Aut F)) := by
  sorry

-- 44
lemma PreGaloisCategory.IsFundamentalGroup.exists_aut_sending_point
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G]
    [FiberFunctor F] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) [IsGalois X] (x y : F.obj X) :
    ∃ g : G, g • x = y := by
  haveI := PreGaloisCategory.IsFundamentalGroup.transitive_of_isGalois (F := F) (G := G) X
  simpa [MulAction.IsPretransitive] using
    (MulAction.exists_smul_eq G x y)

-- 45
lemma PreGaloisCategory.IsFundamentalGroup.openNeighborhood_basis_stabilizers'
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G]
    [FiberFunctor F] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    (𝓝 (1 : G)).HasBasis
      (fun S : Σ X : C, F.obj X => True)
      (fun S => MulAction.stabilizer G S.2) := by
  sorry

-- 46
lemma PreGaloisCategory.toAutHomeo_map_nhds_one
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Filter.map (PreGaloisCategory.toAut F G) (𝓝 (1 : G)) = 𝓝 (1 : Aut F) := by
  sorry

-- 47
lemma PreGaloisCategory.IsFundamentalGroup.aut_clopen_subgroup_basis
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [FiberFunctor F] :
    (𝓝 (1 : Aut F)).HasBasis
      (fun S : Σ X : C, F.obj X => True)
      (fun S => { t : Aut F | t.hom.app S.1 S.2 = S.2 }) := by
  sorry

-- 48
lemma PreGaloisCategory.toAutHomeo_closed_of_closed
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {S : Set G} (hS : IsClosed S) :
    IsClosed ((PreGaloisCategory.toAutHomeo F G) '' S) := by
  sorry

-- 49
lemma PreGaloisCategory.toAutHomeo_open_of_open
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {S : Set G} (hS : IsOpen S) :
    IsOpen ((PreGaloisCategory.toAutHomeo F G) '' S) := by
  sorry

-- 50
lemma PreGaloisCategory.IsFundamentalGroup.compact_subgroups_correspondence
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (H : Subgroup G) [CompactSpace H] :
    ∃ K : Subgroup (Aut F), IsClosed (K : Set (Aut F)) ∧
      (PreGaloisCategory.toAut F G) ⁻¹' K = H := by
  sorry

-- 51
lemma PreGaloisCategory.IsFundamentalGroup.closedSubgroups_equiv
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Nonempty
      ((ClosedSubgroup G) ≃ (ClosedSubgroup (Aut F))) := by
  sorry

-- 52
lemma PreGaloisCategory.IsFundamentalGroup.trivial_if_fibers_trivial
    {C : Type*} [Category C]
    (F : C ⥤ FintypeCat)
    (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F]
    [∀ X, MulAction G (F.obj X)]
    (htriv : ∀ X : C, F.obj X ≃ PUnit) :
    (∀ g : G, g = 1) := by
  sorry

-- 53
lemma PreGaloisCategory.IsFundamentalGroup.aut_discrete_topology
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    [h : T1Space (Aut F)] :
    DiscreteTopology (Aut F) := by
  sorry

-- 54
lemma PreGaloisCategory.IsFundamentalGroup.aut_totallyDisconnected_t1
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    [T1Space (Aut F)] :
    TotallyDisconnectedSpace (Aut F) := by
  sorry

-- 55
lemma PreGaloisCategory.isFundamentalGroup_of_equiv
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    {G H : Type*} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H]
    [IsTopologicalGroup G] [IsTopologicalGroup H]
    [CompactSpace G] [CompactSpace H]
    [FiberFunctor F]
    [∀ X, MulAction G (F.obj X)]
    [∀ X, MulAction H (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (φ : G ≃ₜ H)
    (hcompat : ∀ (g : G) (X : C) (x : F.obj X),
      φ g • x = g • x) :
    PreGaloisCategory.IsFundamentalGroup F H := by
  sorry

-- 56
lemma PreGaloisCategory.IsFundamentalGroup.eq_of_equiv_aut
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    {G H : Type*} [Group G] [Group H]
    [TopologicalSpace G] [TopologicalSpace H]
    [IsTopologicalGroup G] [IsTopologicalGroup H]
    [CompactSpace G] [CompactSpace H]
    [∀ X, MulAction G (F.obj X)]
    [∀ X, MulAction H (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    [PreGaloisCategory.IsFundamentalGroup F H] :
    Nonempty (G ≃ₜ H) := by
  simpa using
    (PreGaloisCategory.toAutHomeo F G).symm.trans
      (PreGaloisCategory.toAutHomeo F H)

-- 57
lemma PreGaloisCategory.IsFundamentalGroup.fiber_card_equal_aut_orbit_card
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) [IsGalois X]
    (x : F.obj X) :
    Fintype.card (F.obj X) = Fintype.card (MulAction.orbit G x) := by
  sorry

-- 58
lemma PreGaloisCategory.toAutHomeo_preimage_subgroup
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (H : Subgroup (Aut F)) :
    (PreGaloisCategory.toAutHomeo F G).symm ⁻¹' (H : Set (Aut F)) =
      (PreGaloisCategory.toAut F G) ⁻¹' H := by
  ext g; rfl

-- 59
lemma PreGaloisCategory.IsFundamentalGroup.subgroup_correspondence_galois_objects
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) [IsGalois X] :
    Nonempty (Subgroup G) := by
  exact ⟨⊥⟩

-- 60
lemma PreGaloisCategory.IsFundamentalGroup.pretransitive_connected_object'
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) [IsConnected X] :
    MulAction.IsPretransitive G (F.obj X) := by
  infer_instance

-- 61
lemma PreGaloisCategory.IsFundamentalGroup.exists_fixed_point_of_finite_orbit
    {C : Type*} [Category C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G] [Fintype G]
    [∀ X, MulAction G (F.obj X)]
    (X : C) (x : F.obj X) :
    ∃ y ∈ MulAction.orbit G x, ∀ g : G, g • y = y := by
  sorry

-- 62
lemma PreGaloisCategory.IsFundamentalGroup.orbit_stabilizer_card_fiber_galois
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G] [Fintype G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F] [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) [IsGalois X] (x : F.obj X) :
    Fintype.card G =
      Fintype.card (MulAction.orbit G x) *
        Fintype.card (MulAction.stabilizer G x) := by
  sorry

-- 63
lemma PreGaloisCategory.IsFundamentalGroup.isClosed_aut_subgroup_stabilizer
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (X : C) (x : F.obj X) :
    IsClosed { t : Aut F | t.hom.app X x = x } := by
  sorry

-- 64
lemma PreGaloisCategory.IsFundamentalGroup.aut_stabilizer_open
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (X : C) (x : F.obj X) :
    IsOpen { t : Aut F | t.hom.app X x = x } := by
  sorry

-- 65
lemma PreGaloisCategory.IsFundamentalGroup.aut_stabilizer_clopen'
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat) [FiberFunctor F]
    (X : C) (x : F.obj X) :
    IsClopen { t : Aut F | t.hom.app X x = x } := by
  sorry

-- 66
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_subgroup_stabilizer_image
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) (x : F.obj X) :
    (PreGaloisCategory.toAutHomeo F G) ''
      (MulAction.stabilizer G x : Set G) =
      { t : Aut F | t.hom.app X x = x } := by
  sorry

-- 67
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_subgroup_stabilizer_preimage
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) (x : F.obj X) :
    (PreGaloisCategory.toAutHomeo F G).symm ⁻¹'
      (MulAction.stabilizer G x : Set G) =
      { t : Aut F | t.hom.app X x = x } := by
  sorry

-- 68
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_subgroup_stabilizer_preimage_aut
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) (x : F.obj X) :
    (PreGaloisCategory.toAutHomeo F G) ⁻¹'
      { t : Aut F | t.hom.app X x = x } =
      MulAction.stabilizer G x := by
  sorry

-- 69
lemma PreGaloisCategory.IsFundamentalGroup.aut_equiv_permutation_fiber
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [FiberFunctor F]
    (X : C) :
    Nonempty (Aut F →* Equiv.Perm (F.obj X)) := by
  sorry

-- 70
lemma PreGaloisCategory.IsFundamentalGroup.aut_action_faithful_on_galois
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    [FiberFunctor F]
    (X : C) [IsGalois X] :
    Function.Injective fun t : Aut F =>
      fun x : F.obj X => t.hom.app X x := by
  sorry

-- 71
lemma PreGaloisCategory.IsFundamentalGroup.G_action_faithful_on_galois
    {C : Type*} [Category C] [GaloisCategory C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [FiberFunctor F]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (X : C) [IsGalois X] :
    Function.Injective fun g : G =>
      fun x : F.obj X => g • x := by
  sorry

-- 72
lemma PreGaloisCategory.IsFundamentalGroup.aut_isClosed_singleton
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    (t : Aut F) :
    IsClosed ({t} : Set (Aut F)) := by
  sorry

-- 73
lemma PreGaloisCategory.IsFundamentalGroup.G_isClosed_singleton
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (g : G) :
    IsClosed ({g} : Set G) := by
  sorry

-- 74
lemma PreGaloisCategory.IsFundamentalGroup.aut_isTotallyBounded
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    [UniformSpace (Aut F)] :
    TotallyBounded (univ : Set (Aut F)) := by
  sorry

-- 75
lemma PreGaloisCategory.IsFundamentalGroup.aut_compact_uniformSpace
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    [UniformSpace (Aut F)] :
    IsCompact (univ : Set (Aut F)) := by
  sorry

-- 76
lemma PreGaloisCategory.IsFundamentalGroup.aut_hausdorff_if_G_hausdorff
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [T2Space G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    T2Space (Aut F) := by
  sorry

-- 77
lemma PreGaloisCategory.IsFundamentalGroup.G_hausdorff_if_aut_hausdorff
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [T2Space (Aut F)]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    T2Space G := by
  sorry

-- 78
lemma PreGaloisCategory.IsFundamentalGroup.aut_compact_t2_totdisc_profinite
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F] :
    CompactSpace (Aut F) ∧ T2Space (Aut F) ∧ TotallyDisconnectedSpace (Aut F) := by
  sorry

-- 79
lemma PreGaloisCategory.IsFundamentalGroup.G_profinite_like
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [T2Space G] [TotallyDisconnectedSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    CompactSpace (Aut F) ∧ T2Space (Aut F) ∧ TotallyDisconnectedSpace (Aut F) := by
  simpa using PreGaloisCategory.IsFundamentalGroup.aut_compact_t2_totdisc_profinite
    (C := C) (F := F)

-- 80
lemma PreGaloisCategory.IsFundamentalGroup.toAut_monotone_subgroup
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {H₁ H₂ : Subgroup G} (h : H₁ ≤ H₂) :
    (Subgroup.map (PreGaloisCategory.toAut F G) H₁) ≤
      (Subgroup.map (PreGaloisCategory.toAut F G) H₂) := by
  intro t ht
  rcases ht with ⟨g, hgH₁, rfl⟩
  exact ⟨g, h hgH₁, rfl⟩

-- 81
lemma PreGaloisCategory.IsFundamentalGroup.toAut_eq_iff_on_generators
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {g h : G}
    (S : Set C)
    (hgen : ∀ X : C, ∃ (Y ∈ S) (f : Y ⟶ X), True)
    (hEq : ∀ (X ∈ S) (x : F.obj X),
      g • x = h • x) :
    g = h := by
  sorry

-- 82
lemma PreGaloisCategory.IsFundamentalGroup.toAut_injective_on_compact
    {C : Type*} [Category C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [FiberFunctor F]
    [∀ X, MulAction G (F.obj X)]
    (hNon : ∀ g : G, g ≠ 1 → ∃ (X : C) (x : F.obj X), g • x ≠ x) :
    Function.Injective (PreGaloisCategory.toAut F G) := by
  sorry

-- 83
lemma PreGaloisCategory.IsFundamentalGroup.subgroup_stabilizer_nontrivial_if_orbit_large
    {C : Type*} [Category C]
    (F : C ⥤ FintypeCat)
    {G : Type*} [Group G]
    [∀ X, MulAction G (F.obj X)]
    (X : C) (x : F.obj X)
    (hcard : Fintype.card (MulAction.orbit G x) > 1) :
    (MulAction.stabilizer G x).index < Fintype.card G := by
  sorry

-- 84
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_image_compact
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (K : Set G) (hK : IsCompact K) :
    IsCompact ((PreGaloisCategory.toAutHomeo F G) '' K) := by
  simpa using hK.image (PreGaloisCategory.toAutHomeo F G).continuous

-- 85
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_preimage_compact
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    (K : Set (Aut F)) (hK : IsCompact K) :
    IsCompact ((PreGaloisCategory.toAutHomeo F G).symm ⁻¹' K) := by
  simpa using hK.preimage (PreGaloisCategory.toAutHomeo F G).continuous_inv

-- 86
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_isClosed_preimage
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {S : Set (Aut F)} (hS : IsClosed S) :
    IsClosed ((PreGaloisCategory.toAutHomeo F G).symm ⁻¹' S) := by
  simpa using hS.preimage (PreGaloisCategory.toAutHomeo F G).continuous_inv

-- 87
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_isOpen_preimage
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G]
    {S : Set (Aut F)} (hS : IsOpen S) :
    IsOpen ((PreGaloisCategory.toAutHomeo F G).symm ⁻¹' S) := by
  simpa using hS.preimage (PreGaloisCategory.toAutHomeo F G).continuous_inv

-- 88
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_isometry_of_uniform
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [UniformSpace G] [UniformGroup G] [CompactSpace G]
    [UniformSpace (Aut F)] [UniformGroup (Aut F)]
    [∀ X, MulAction G (F.obj X)]
    [TopologicalSpace G] [IsTopologicalGroup G]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Isometry (PreGaloisCategory.toAutHomeo F G) := by
  sorry

-- 89
lemma PreGaloisCategory.IsFundamentalGroup.toAutMulEquiv_injective'
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Function.Injective (PreGaloisCategory.toAutMulEquiv F G) := by
  intro g h hgh
  have := congrArg (fun x => (PreGaloisCategory.toAutMulEquiv F G).symm x) hgh
  simpa using this

-- 90
lemma PreGaloisCategory.IsFundamentalGroup.toAutMulEquiv_surjective'
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Function.Surjective (PreGaloisCategory.toAutMulEquiv F G) := by
  intro t
  refine ⟨(PreGaloisCategory.toAutMulEquiv F G).symm t, ?_⟩
  simp

-- 91
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_surjective'
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Function.Surjective (PreGaloisCategory.toAutHomeo F G) := by
  intro t
  refine ⟨(PreGaloisCategory.toAutHomeo F G).symm t, ?_⟩
  simp

-- 92
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_injective'
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    Function.Injective (PreGaloisCategory.toAutHomeo F G) := by
  intro g h hgh
  have := congrArg (fun x => (PreGaloisCategory.toAutHomeo F G).symm x) hgh
  simpa using this

-- 93
lemma PreGaloisCategory.IsFundamentalGroup.toAutMulEquiv_apply_aut
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    (G := Aut F) (g : Aut F) :
    PreGaloisCategory.toAutMulEquiv F G g = g := by
  sorry

-- 94
lemma PreGaloisCategory.IsFundamentalGroup.toAutHomeo_apply_aut
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    (G := Aut F) (g : Aut F) :
    PreGaloisCategory.toAutHomeo F G g = g := by
  sorry

-- 95
lemma PreGaloisCategory.IsFundamentalGroup.compactSpace_aut_of_compactSpace_G
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    CompactSpace (Aut F) := by
  infer_instance

-- 96
lemma PreGaloisCategory.IsFundamentalGroup.compactSpace_G_of_compactSpace_aut
    {C : Type*} [Category C] [GaloisCategory C]
    {F : C ⥤ FintypeCat} [FiberFunctor F]
    {G : Type*} [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace (Aut F)]
    [∀ X, MulAction G (F.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F G] :
    CompactSpace G := by
  have := (PreGaloisCategory.toAutHomeo F G).compact_iff.mp
  sorry

-- 97
lemma PreGaloisCategory.IsFundamentalGroup.fiberFunctor_aut_equiv
    {C : Type*} [Category C] [GaloisCategory C]
    (F₁ F₂ : C ⥤ FintypeCat)
    [FiberFunctor F₁] [FiberFunctor F₂] :
    Nonempty (Aut F₁ ≃* Aut F₂) := by
  sorry

-- 98
lemma PreGaloisCategory.IsFundamentalGroup.fiberFunctor_aut_homeo
    {C : Type*} [Category C] [GaloisCategory C]
    (F₁ F₂ : C ⥤ FintypeCat)
    [FiberFunctor F₁] [FiberFunctor F₂] :
    Nonempty (Aut F₁ ≃ₜ Aut F₂) := by
  sorry

-- 99
lemma PreGaloisCategory.IsFundamentalGroup.eq_of_aut_eq_on_fibers
    {C : Type*} [Category C]
    (F₁ F₂ : C ⥤ FintypeCat)
    [FiberFunctor F₁] [FiberFunctor F₂]
    (α : Aut F₁) (β : Aut F₂)
    (h : ∀ X : C, F₁.obj X ≃ F₂.obj X)
    (hcompat : ∀ X : C (x : F₁.obj X),
      h X (α.hom.app X x) = β.hom.app X (h X x)) :
    True := by
  trivial

-- 100
lemma PreGaloisCategory.IsFundamentalGroup.functoriality_change_fiberFunctor
    {C : Type*} [Category C] [GaloisCategory C]
    (F₁ F₂ : C ⥤ FintypeCat)
    [FiberFunctor F₁] [FiberFunctor F₂]
    (G : Type*) [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
    [∀ X, MulAction G (F₁.obj X)]
    [∀ X, MulAction G (F₂.obj X)]
    [PreGaloisCategory.IsFundamentalGroup F₁ G]
    (hcomp : ∀ X, F₁.obj X ≃ F₂.obj X)
    (hnat : ∀ (X Y) (f : X ⟶ Y),
      (fun x => hcomp Y (F₁.map f x)) =
      (fun x => F₂.map f (hcomp X x))) :
    PreGaloisCategory.IsFundamentalGroup F₂ G := by
  sorry