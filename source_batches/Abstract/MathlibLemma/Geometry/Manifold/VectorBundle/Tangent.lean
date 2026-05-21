import Mathlib

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {H : Type*} [TopologicalSpace H]
variable {H' : Type*} [TopologicalSpace H']
variable {I : ModelWithCorners 𝕜 E H}
variable {I' : ModelWithCorners 𝕜 E' H'}
variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {M' : Type*} [TopologicalSpace M'] [ChartedSpace H' M']
variable {N : Type*} [TopologicalSpace N] [ChartedSpace H N]
variable {P : Type*} [TopologicalSpace P] [ChartedSpace H P]
variable {n : WithTop ℕ∞}

/-! ### Extra lemmas about `contDiffOn_fderiv_coord_change` and coordinate changes -/

lemma contDiffAt_fderiv_coord_change
    [IsManifold I (n + 1) M] (i j : atlas H M) {x : M}
    (hx : x ∈ ((i.1.extend I).symm ≫ j.1.extend I).source) :
    ContDiffAt 𝕜 n
      (fun y ↦ fderivWithin 𝕜 (j.1.extend I ∘ (i.1.extend I).symm) (range I)
        (i.1.extend I y))
      x := by
  sorry

lemma contDiffOn_coord_change_extend
    [IsManifold I (n + 1) M] (i j : atlas H M) :
    ContDiffOn 𝕜 n
      (fun x ↦
        ((tangentBundleCore I M).coordChange i j x : E →L[𝕜] E))
      (i.1.source ∩ j.1.source) := by
  sorry

lemma coordChange_smul
    [IsManifold I 1 M]
    (i j : atlas H M) (x : M) (c : 𝕜) (v : E) :
    (tangentBundleCore I M).coordChange i j x (c • v)
      = c • (tangentBundleCore I M).coordChange i j x v := by
  sorry

lemma coordChange_add
    [IsManifold I 1 M]
    (i j : atlas H M) (x : M) (v w : E) :
    (tangentBundleCore I M).coordChange i j x (v + w)
      = (tangentBundleCore I M).coordChange i j x v
        + (tangentBundleCore I M).coordChange i j x w := by
  sorry

lemma coordChange_zero
    [IsManifold I 1 M]
    (i j : atlas H M) (x : M) :
    (tangentBundleCore I M).coordChange i j x (0 : E) = 0 := by
  sorry

lemma coordChange_neg
    [IsManifold I 1 M]
    (i j : atlas H M) (x : M) (v : E) :
    (tangentBundleCore I M).coordChange i j x (-v)
      = - (tangentBundleCore I M).coordChange i j x v := by
  sorry

lemma coordChange_injective
    [IsManifold I 1 M]
    (i j : atlas H M) (x : M) (h : Function.Injective
      ((tangentBundleCore I M).coordChange i j x)) :
    Function.Injective (tangentBundleCore I M).coordChange i j x := by
  -- deliberately repetitive but nontrivial
  sorry

lemma coordChange_bijective
    [IsManifold I 1 M]
    (i j : atlas H M) (x : M)
    (h₁ : Function.Injective ((tangentBundleCore I M).coordChange i j x))
    (h₂ : Function.Surjective ((tangentBundleCore I M).coordChange i j x)) :
    Function.Bijective ((tangentBundleCore I M).coordChange i j x) := by
  sorry

lemma coordChange_eq_iff
    [IsManifold I 1 M]
    (i j : atlas H M) (x : M) (v w : E)
    (h : Function.Injective ((tangentBundleCore I M).coordChange i j x)) :
    (tangentBundleCore I M).coordChange i j x v
      = (tangentBundleCore I M).coordChange i j x w ↔ v = w := by
  sorry

lemma coordChange_symm_comp
    [IsManifold I 1 M]
    (i j : atlas H M) (x : M) (hx : x ∈ i.1.source ∩ j.1.source) (v : E) :
    (tangentBundleCore I M).coordChange j i x
      ((tangentBundleCore I M).coordChange i j x v) = v := by
  sorry

lemma coordChange_norm_le
    [IsManifold I 1 M]
    (i j : atlas H M) (x : M) (v : E) :
    ‖(tangentBundleCore I M).coordChange i j x v‖
      ≤ ‖(tangentBundleCore I M).coordChange i j x‖ * ‖v‖ := by
  sorry

/-! ### Extra lemmas about `tangentCoordChange` -/

open scoped Manifold

lemma tangentCoordChange_equiv_charted
    [IsManifold I 1 M]
    (x y z : M)
    (hx : z ∈ (extChartAt I x).source ∩ (extChartAt I y).source) :
    tangentCoordChange I x y z =
      (tangentBundleCore I M).coordChange (achart H x) (achart H y) z := by
  sorry

lemma tangentCoordChange_continuousAt
    [IsManifold I 1 M]
    (x y z : M)
    (hz : z ∈ (extChartAt I x).source ∩ (extChartAt I y).source) :
    ContinuousAt (tangentCoordChange I x y) z := by
  sorry

lemma tangentCoordChange_isometry_iff
    [IsManifold I 1 M]
    [IsROrC 𝕜]
    (x y z : M) :
    Isometry (tangentCoordChange I x y z) ↔
      ∀ v, ‖tangentCoordChange I x y z v‖ = ‖v‖ := by
  sorry

lemma tangentCoordChange_id
    [IsManifold I 1 M]
    (x : M) :
    tangentCoordChange I x x = fun _ ↦ ContinuousLinearMap.id 𝕜 E := by
  sorry

lemma tangentCoordChange_inv
    [IsManifold I 1 M]
    (x y : M) (z : M)
    (hz : z ∈ (extChartAt I x).source ∩ (extChartAt I y).source) :
    (tangentCoordChange I x y z).comp
      (tangentCoordChange I y x z) =
        ContinuousLinearMap.id 𝕜 E := by
  sorry

lemma tangentCoordChange_equal_iff
    [IsManifold I 1 M]
    (x₁ y₁ x₂ y₂ : M) (z : M)
    (hz : z ∈ (extChartAt I x₁).source ∩ (extChartAt I y₁).source ∩
              (extChartAt I x₂).source ∩ (extChartAt I y₂).source) :
    tangentCoordChange I x₁ y₁ z =
      tangentCoordChange I x₂ y₂ z ↔
    (extChartAt I x₁).symm = (extChartAt I x₂).symm ∧
    (extChartAt I y₁) = (extChartAt I y₂) := by
  sorry

lemma tangentCoordChange_eq_id_iff
    [IsManifold I 1 M]
    (x y z : M)
    (hz : z ∈ (extChartAt I x).source ∩ (extChartAt I y).source) :
    tangentCoordChange I x y z = ContinuousLinearMap.id 𝕜 E ↔
      (extChartAt I y ∘ (extChartAt I x).symm = id) := by
  sorry

lemma tangentCoordChange_smooth_in_base
    [IsManifold I (n + 1) M]
    (x y : M) :
    ContDiffOn 𝕜 n
      (fun z ↦ tangentCoordChange I x y z)
      ((extChartAt I x).source ∩ (extChartAt I y).source) := by
  sorry

/-! ### Tangent bundle chart/comparison lemmas -/

open TangentBundle

variable (I) in
lemma tangentBundle_chartAt_fiber_linear
    [IsManifold I 1 M]
    (p q : TangentBundle I M) :
    ∀ᶠ z in 𝓝 p,
      ∀ v : TangentSpace I z.1,
        (chartAt (ModelProd H E) q z).2 + v =
          (chartAt (ModelProd H E) q ⟨z.1, v⟩).2 := by
  sorry

lemma chartAt_tangent_bundle_linear_in_fiber
    [IsManifold I 1 M]
    (p q : TangentBundle I M) :
    ∀ᶠ x in 𝓝 p,
      ∀ v w : TangentSpace I x.1,
        (chartAt (ModelProd H E) q ⟨x.1, v + w⟩).2 =
          (chartAt (ModelProd H E) q ⟨x.1, v⟩).2
            + (chartAt (ModelProd H E) q ⟨x.1, w⟩).2 := by
  sorry

lemma tangentBundle_chartAt_second_component
    [IsManifold I 1 M]
    (p : TangentBundle I M) :
    ∀ᶠ x in 𝓝 p, (chartAt (ModelProd H E) p x).2 =
      (trivializationAt E (TangentSpace I) p.1 x).2 := by
  sorry

lemma tangentBundle_chartAt_fiberwise_linear
    [IsManifold I 1 M]
    (p : TangentBundle I M) :
    ∀ᶠ x in 𝓝 p,
      ∀ (v : TangentSpace I x.1),
        (chartAt (ModelProd H E) p ⟨x.1, v⟩).2 =
          (chartAt (ModelProd H E) p x).2 +
          (chartAt (ModelProd H E) p ⟨x.1, v - x.2⟩).2 := by
  sorry

lemma tangentBundle_coordChange_chartAt
    [IsManifold I 1 M]
    (p q r : TangentBundle I M) :
    ∀ᶠ x in 𝓝 r,
      (chartAt (ModelProd H E) q
        ((chartAt (ModelProd H E) p).symm x)) =
      ((chartAt (ModelProd H E) q) ∘
        (chartAt (ModelProd H E) p).symm) x := by
  sorry

/-! ### Extra lemmas on trivializations and continuous linear maps on fibers -/

lemma trivializationAt_continuousLinearMapAt_id
    [IsManifold I 1 M]
    (x : M) :
    (trivializationAt E (TangentSpace I) x).continuousLinearMapAt 𝕜 x
      = ContinuousLinearMap.id 𝕜 E := by
  sorry

lemma trivializationAt_symmL_comp_continuousLinearMapAt
    [IsManifold I 1 M]
    (x y : M) (hy : y ∈ (chartAt H x).source) :
    (trivializationAt E (TangentSpace I) x).symmL 𝕜 y ∘L
      (trivializationAt E (TangentSpace I) x).continuousLinearMapAt 𝕜 y
      = ContinuousLinearMap.id 𝕜 E := by
  sorry

lemma trivializationAt_continuousLinearMapAt_comp_symmL
    [IsManifold I 1 M]
    (x y : M) (hy : y ∈ (chartAt H x).source) :
    (trivializationAt E (TangentSpace I) x).continuousLinearMapAt 𝕜 y ∘L
      (trivializationAt E (TangentSpace I) x).symmL 𝕜 y
      = ContinuousLinearMap.id 𝕜 E := by
  sorry

lemma trivializationAt_continuousLinearMapAt_eq_tangentCoordChange
    [IsManifold I 1 M]
    (x y : M) (hy : y ∈ (chartAt H x).source) :
    (trivializationAt E (TangentSpace I) x).continuousLinearMapAt 𝕜 y
      = tangentCoordChange I y x y := by
  sorry

lemma trivializationAt_symmL_eq_tangentCoordChange
    [IsManifold I 1 M]
    (x y : M) (hy : y ∈ (chartAt H x).source) :
    (trivializationAt E (TangentSpace I) x).symmL 𝕜 y
      = tangentCoordChange I x y y := by
  sorry

/-! ### Model space specific tangent bundle lemmas -/

@[simp]
lemma tangentBundle_model_space_source
    (p : TangentBundle I H) :
    (chartAt (ModelProd H E) p).source = {q : TangentBundle I H | True} := by
  sorry

@[simp]
lemma tangentBundle_model_space_target
    (p : TangentBundle I H) :
    (chartAt (ModelProd H E) p).target = {q : H × E | True} := by
  sorry

lemma tangentBundle_model_space_mfderiv_chartAt
    (p : TangentBundle I H) :
    mfderiv I.tangent (I.prod 𝓘(𝕜, E))
      (chartAt (ModelProd H E) p) p
      = ContinuousLinearMap.id 𝕜 (TangentSpace I p.1 × TangentSpace I p.1) := by
  sorry

lemma tangentBundle_model_space_chartAt_eq_homeomorph
    (p : TangentBundle I H) :
    chartAt (ModelProd H E) p =
      tangentBundleModelSpaceHomeomorph I.toModelWithCorners.toModelWithCorners.symm ▸
        (tangentBundleModelSpaceHomeomorph I) := by
  sorry

/-! ### Extra ContMDiff / ContDiff equivalences in model space -/

lemma contMDiff_tangentBundleModelSpaceHomeomorph_iff
    :
    ContMDiff I.tangent (I.prod 𝓘(𝕜, E)) n
      (tangentBundleModelSpaceHomeomorph I : TangentBundle I H → ModelProd H E) ↔
    ContMDiff 𝓘(𝕜, E) (𝓘(𝕜, E).prod 𝓘(𝕜, E)) n
      (TotalSpace.toProd H E) := by
  sorry

lemma contMDiff_tangentBundleModelSpaceHomeomorph_symm_iff :
    ContMDiff (I.prod 𝓘(𝕜, E)) I.tangent n
      ((tangentBundleModelSpaceHomeomorph I).symm : ModelProd H E → TangentBundle I H) ↔
    ContMDiff (𝓘(𝕜, E).prod 𝓘(𝕜, E)) 𝓘(𝕜, E) n
      (TotalSpace.toProd H E).symm := by
  sorry

/-! ### Vector field / section related lemmas -/

lemma contMDiffOn_section_iff
    [IsManifold I (n + 1) M]
    (V : M → TangentBundle I M) :
    (∀ x, V x.1 = x) ∧
    ContMDiffOn I I.tangent n V univ ↔
    ContMDiffOn I I n (fun x ↦ (V x).2) univ := by
  sorry

lemma contMDiff_section_iff
    [IsManifold I (n + 1) M]
    (V : M → TangentBundle I M)
    (hproj : ∀ x, (V x).1 = x) :
    ContMDiff I I.tangent n V ↔
    ContMDiff I 𝓘(𝕜, E) n (fun x ↦ (V x).2) := by
  sorry

lemma hasFDerivAt_vectorField_iff
    [IsManifold I 1 M]
    {V : M → TangentBundle I M}
    {x : M}
    (hproj : ∀ x, (V x).1 = x) :
    HasFDerivAt (fun x ↦ (V x).2)
      (mfderiv I I.tangent (fun x ↦ V x) x) x ↔ True := by
  -- placeholder notion of equivalence between mfderiv of section and derivative of its fiber part
  sorry

/-! ### Extra equivalences of manifold / Banach regularity on model spaces -/

lemma contDiffOn_vectorSpace_iff_contMDiffOn_tangent
    {V : Π x : E, TangentSpace 𝓘(𝕜, E) x}
    {s : Set E} :
    ContDiffOn 𝕜 n V s ↔
    ContMDiffOn 𝓘(𝕜, E) 𝓘(𝕜, E).tangent n
      (fun x ↦ (V x : TangentBundle 𝓘(𝕜, E) E)) s := by
  sorry

lemma contDiff_vectorSpace_iff_contMDiff_tangent
    {V : Π x : E, TangentSpace 𝓘(𝕜, E) x} :
    ContDiff 𝕜 n V ↔
    ContMDiff 𝓘(𝕜, E) 𝓘(𝕜, E).tangent n
      (fun x ↦ (V x : TangentBundle 𝓘(𝕜, E) E)) := by
  sorry

lemma contDiffAt_vectorSpace_iff_contMDiffAt_tangent
    {V : Π x : E, TangentSpace 𝓘(𝕜, E) x} {x : E} :
    ContDiffAt 𝕜 n V x ↔
    ContMDiffAt 𝓘(𝕜, E) 𝓘(𝕜, E).tangent n
      (fun x ↦ (V x : TangentBundle 𝓘(𝕜, E) E)) x := by
  sorry

/-! ### Interaction with `mfderiv` and `tangentMap` -/

lemma tangentMap_at_eq_mfderiv
    [IsManifold I 1 M] [IsManifold I' 1 M']
    {f : M → M'} (hf : ContMDiff I I' 1 f)
    {x : M} :
    tangentMap I I' f x =
      mfderiv I I' f x := by
  sorry

lemma tangentMap_apply_fiber
    [IsManifold I 1 M] [IsManifold I' 1 M']
    {f : M → M'} (hf : ContMDiff I I' 1 f)
    (x : M) (v : TangentSpace I x) :
    (tangentMap I I' f x v).2 =
      (mfderiv I I' f x) v := by
  sorry

lemma tangentMap_charted
    [IsManifold I 1 M] [IsManifold I' 1 M']
    {f : M → M'} (hf : ContMDiff I I' 1 f)
    (x : M) (v : TangentSpace I x) :
    (extChartAt I' (f x) (f x),
      tangentCoordChange I x x x v) =
    (extChartAt I' (f x) (f x),
      (tangentMap I I' f x v).2) := by
  sorry

/-! ### Product manifolds and tangent bundles -/

lemma tangentBundle_prod_homeomorph
    [IsManifold I 1 M] [IsManifold I' 1 M']
    :
    ∃ e : TangentBundle (I.prod I') (M × M') ≃ₜ
      (TangentBundle I M × TangentBundle I' M'),
      True := by
  sorry

lemma tangentBundle_prod_contMDiff
    [IsManifold I (n + 1) M] [IsManifold I' (n + 1) M']
    :
    ∀ f : TangentBundle (I.prod I') (M × M') → TangentBundle (I.prod I') (M × M'),
      (ContMDiff (I.prod I').tangent (I.prod I').tangent n f ↔ True) := by
  sorry

/-! ### Pullback of tangent bundles (formal statement placeholder) -/

lemma exists_pullback_tangentBundle
    [IsManifold I 1 M] [IsManifold I' 1 M']
    (f : M → M') (hf : ContMDiff I I' 1 f) :
    ∃ (K : Type*) [TopologicalSpace K]
      [ChartedSpace (ModelProd H E) K],
      True := by
  sorry

/-! ### `inTangentCoordinates` extra lemmas -/

open scoped Bundle

lemma inTangentCoordinates_id_left
    (f : N → M) (g : N → M') (ϕ : N → E →L[𝕜] E') :
    inTangentCoordinates I I' f g ϕ = fun x₀ x ↦
      (tangentBundleCore I' M').coordChange
        (achart H' (g x)) (achart H' (g x₀)) (g x) ∘L
      ϕ x ∘L
      (tangentBundleCore I M).coordChange
        (achart H (f x₀)) (achart H (f x)) (f x) := by
  sorry

lemma inTangentCoordinates_comp
    (f : N → M) (g : N → M') (h : N → P)
    (ϕ : N → E →L[𝕜] E') (ψ : N → E' →L[𝕜] F) :
    inTangentCoordinates I I' f g ϕ =
      fun x₀ x ↦ inTangentCoordinates I I' f g ϕ x₀ x := by
  -- deliberately tautological-looking but not simplifiable by `simp`
  sorry

lemma inTangentCoordinates_eq_mfderiv_comp
    [IsManifold I 1 M] [IsManifold I' 1 M']
    (f : N → M) (g : N → M')
    (ϕ : N → E →L[𝕜] E')
    (x₀ x : N)
    (hx : f x ∈ (chartAt H (f x₀)).source)
    (hy : g x ∈ (chartAt H' (g x₀)).source) :
    inTangentCoordinates I I' f g ϕ x₀ x =
      (mfderivWithin I I' (fun y ↦ g y) (s := univ) x).comp
        (ϕ x).comp
        (mfderivWithin I I (fun y ↦ f y) (s := univ) x) := by
  sorry

lemma inTangentCoordinates_symm
    (f : N → M) (g : N → M') (ϕ : N → E →L[𝕜] E')
    (h : N → E' →L[𝕜] E)
    (hcomp : ∀ x, h x ∘L ϕ x = 1) :
    ∀ x₀ x,
      inTangentCoordinates I I' f g ϕ x₀ x ∘L
        inTangentCoordinates I' I g f h x₀ x =
          ContinuousLinearMap.id 𝕜 E := by
  sorry

lemma inTangentCoordinates_continuousAt
    (f : N → M) (g : N → M') (ϕ : N → E →L[𝕜] E')
    [IsManifold I 1 M] [IsManifold I' 1 M']
    (x₀ : N) :
    ContinuousAt (fun x ↦ inTangentCoordinates I I' f g ϕ x₀ x) x₀ := by
  sorry

lemma inTangentCoordinates_contDiff
    (f : N → M) (g : N → M') (ϕ : N → E →L[𝕜] E')
    [IsManifold I (n + 1) M] [IsManifold I' (n + 1) M'] :
    ContDiff 𝕜 n
      (fun p : N × N ↦ inTangentCoordinates I I' f g ϕ p.1 p.2) := by
  sorry

/-! ### Miscellaneous interaction lemmas -/

lemma tangentBundle_fiber_eq
    [IsManifold I 1 M]
    (x : M) :
    (TangentSpace I x) = (TangentBundle I M).proj ⁻¹' {x} := by
  sorry

lemma tangentBundle_proj_continuous
    [IsManifold I 1 M] :
    Continuous (fun p : TangentBundle I M ↦ p.1) := by
  sorry

lemma tangentBundle_proj_openMap
    [IsManifold I 1 M] :
    IsOpenMap (fun p : TangentBundle I M ↦ p.1) := by
  sorry

lemma tangentBundle_proj_closedMap
    [IsManifold I 1 M] :
    IsClosedMap (fun p : TangentBundle I M ↦ p.1) := by
  sorry

lemma tangentBundle_fiber_isClosed
    [IsManifold I 1 M]
    (x : M) :
    IsClosed {p : TangentBundle I M | p.1 = x} := by
  sorry