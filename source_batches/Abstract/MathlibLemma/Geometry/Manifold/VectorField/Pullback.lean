import Mathlib

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {H : Type*} [TopologicalSpace H]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {I : ModelWithCorners 𝕜 E H}
variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {H' : Type*} [TopologicalSpace H']
variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
variable {I' : ModelWithCorners 𝕜 E' H']
variable {M' : Type*} [TopologicalSpace M'] [ChartedSpace H' M']
variable {H'' : Type*} [TopologicalSpace H'']
variable {E'' : Type*} [NormedAddCommGroup E''] [NormedSpace 𝕜 E'']
variable {I'' : ModelWithCorners 𝕜 E'' H'']
variable {M'' : Type*} [TopologicalSpace M''] [ChartedSpace H'' M'']
variable {s t u : Set M} {s' t' : Set M'} {x y z : M} {x' : M'}
variable {f g h : M → M'} {V W : ∀ x : M, TangentSpace I x}
variable {V' W' : ∀ x : M', TangentSpace I' x}
variable {n m : WithTop ℕ∞}

/-! ### Basic properties of `IsManifold` and `minSmoothness` -/

lemma IsManifold.of_le_of_eq
    {n₁ n₂ : WithTop ℕ∞} (h₁ : IsManifold I n₁ M) (h₂ : n₂ ≤ n₁) (h₃ : n₁ = n₂) :
    IsManifold I n₂ M := by
  sorry

lemma IsManifold.of_le_minSmoothness_succ
    {n : ℕ} [IsManifold I (minSmoothness 𝕜 n.succ) M] :
    IsManifold I (ofNat n) M := by
  sorry

lemma IsManifold.prod
    {n₁ n₂ : WithTop ℕ∞} [IsManifold I n₁ M] [IsManifold I' n₂ M'] :
    IsManifold (I.prod I') (min n₁ n₂) (M × M') := by
  sorry

lemma IsManifold.of_equiv
    {n : WithTop ℕ∞} [IsManifold I n M]
    (e : M ≃ M') (he : Continuous e) (he' : Continuous e.symm)
    (hcharts : ∀ x, ∃ c : ChartedSpace H' M', True) :
    IsManifold I n M' := by
  sorry

lemma IsManifold.compact_of_finite_dimensional
    [FiniteDimensional 𝕜 E] [IsManifold I n M]
    (hM : CompactSpace M) :
    True := by
  -- placeholder lemma about interaction of compactness and manifold structure
  sorry

/-! ### Basic algebraic structure on vector fields -/

lemma VectorField.mpullback_add'
    {f : M → M'} {V₁ V₂ : ∀ x : M', TangentSpace I' x} :
    VectorField.mpullback I I' f (V₁ + V₂)
      = VectorField.mpullback I I' f V₁
        + VectorField.mpullback I I' f V₂ := by
  sorry

lemma VectorField.mpullbackWithin_add'
    {f : M → M'} {V₁ V₂ : ∀ x : M', TangentSpace I' x} {s : Set M} :
    VectorField.mpullbackWithin I I' f (V₁ + V₂) s
      = VectorField.mpullbackWithin I I' f V₁ s
        + VectorField.mpullbackWithin I I' f V₂ s := by
  sorry

lemma VectorField.mpullbackWithin_sub
    {f : M → M'} {V₁ V₂ : ∀ x : M', TangentSpace I' x} {s : Set M} :
    VectorField.mpullbackWithin I I' f (V₁ - V₂) s
      = VectorField.mpullbackWithin I I' f V₁ s
        - VectorField.mpullbackWithin I I' f V₂ s := by
  sorry

lemma VectorField.mpullback_sub
    {f : M → M'} {V₁ V₂ : ∀ x : M', TangentSpace I' x} :
    VectorField.mpullback I I' f (V₁ - V₂)
      = VectorField.mpullback I I' f V₁
        - VectorField.mpullback I I' f V₂ := by
  sorry

lemma VectorField.mpullbackWithin_smul'
    {f : M → M'} {V : ∀ x : M', TangentSpace I' x} {s : Set M} {c : 𝕜} :
    VectorField.mpullbackWithin I I' f (c • V) s
      = c • VectorField.mpullbackWithin I I' f V s := by
  sorry

lemma VectorField.mpullbackWithin_isLinearMap
    (f : M → M') (s : Set M) :
    IsLinearMap 𝕜 fun V : (∀ x : M', TangentSpace I' x) =>
      VectorField.mpullbackWithin I I' f V s := by
  sorry

lemma VectorField.mpullback_isLinearMap
    (f : M → M') :
    IsLinearMap 𝕜 fun V : (∀ x : M', TangentSpace I' x) =>
      VectorField.mpullback I I' f V := by
  sorry

lemma VectorField.mpullbackWithin_pointwise_smul
    {f : M → M'} {s : Set M} {φ : M' → 𝕜}
    {V : ∀ x : M', TangentSpace I' x} :
    VectorField.mpullbackWithin I I' f (fun x' => φ x' • V x') s
      = fun x => (φ (f x)) • VectorField.mpullbackWithin I I' f V s x := by
  sorry

lemma VectorField.mpullback_pointwise_smul
    {f : M → M'} {φ : M' → 𝕜}
    {V : ∀ x : M', TangentSpace I' x} :
    VectorField.mpullback I I' f (fun x' => φ x' • V x')
      = fun x => (φ (f x)) • VectorField.mpullback I I' f V x := by
  sorry

/-! ### Functoriality and naturality of pullback -/

lemma VectorField.mpullbackWithin_comp_of_left'
    {g : M' → M''} {f : M → M'} {V : ∀ x : M'', TangentSpace I'' x}
    {s : Set M} {t : Set M'} {x : M}
    (hf : MDifferentiableWithinAt I I' f s x)
    (hg : MDifferentiableWithinAt I' I'' g t (f x))
    (hmap : MapsTo f s t)
    (hu : UniqueMDiffWithinAt I s x)
    (hinv : (mfderivWithin I' I'' g t (f x)).IsInvertible) :
    VectorField.mpullbackWithin I I'' (g ∘ f) V s x
      = VectorField.mpullbackWithin I I' f
          (VectorField.mpullbackWithin I' I'' g V t) s x := by
  sorry

lemma VectorField.mpullback_comp
    {g : M' → M''} {f : M → M'} {V : ∀ x : M'', TangentSpace I'' x}
    (hf : MDifferentiableAt I I' f x)
    (hg : MDifferentiableAt I' I'' g (f x))
    (hinv : (mfderiv I' I'' g (f x)).IsInvertible) :
    VectorField.mpullback I I'' (g ∘ f) V x
      = VectorField.mpullback I I' f
          (VectorField.mpullback I' I'' g V) x := by
  sorry

lemma VectorField.mpullbackWithin_congr
    {f f' : M → M'} {V : ∀ x : M', TangentSpace I' x}
    {s : Set M}
    (hff' : ∀ᶠ x in 𝓝[s] x, f x = f' x)
    (hder : ∀ᶠ x in 𝓝[s] x,
      mfderivWithin I I' f s x = mfderivWithin I I' f' s x) :
    ∀ᶠ x in 𝓝[s] x,
      VectorField.mpullbackWithin I I' f V s x
        = VectorField.mpullbackWithin I I' f' V s x := by
  sorry

lemma VectorField.mpullback_congr
    {f f' : M → M'} {V : ∀ x : M', TangentSpace I' x}
    (hff' : ∀ᶠ x in 𝓝 x, f x = f' x)
    (hder : ∀ᶠ x in 𝓝 x,
      mfderiv I I' f x = mfderiv I I' f' x) :
    ∀ᶠ x in 𝓝 x,
      VectorField.mpullback I I' f V x
        = VectorField.mpullback I I' f' V x := by
  sorry

lemma VectorField.mpullbackWithin_comp_id_left
    (V : ∀ x : M', TangentSpace I' x) (s : Set M) :
    VectorField.mpullbackWithin I I' (id : M → M') V s
      = fun x => (mfderivWithin I I' (id : M → M') s x).inverse (V x) := by
  sorry

lemma VectorField.mpullback_comp_id_left
    (V : ∀ x : M, TangentSpace I x) :
    VectorField.mpullback I I (id : M → M) V
      = V := by
  -- stronger version with no `[simp]` tag
  sorry

lemma VectorField.mpullback_comp_id_right
    {f : M → M'} (V : ∀ x : M, TangentSpace I x) :
    VectorField.mpullback I I (fun x => x) V
      = V := by
  sorry

lemma VectorField.mpullbackWithin_comp_id
    {f : M → M'} {s : Set M}
    (V : ∀ x : M', TangentSpace I' x) :
    VectorField.mpullbackWithin I I' (fun x => f x) V s
      = fun x => (mfderivWithin I I' f s x).inverse (V (f x)) := by
  sorry

lemma VectorField.mpullback_comp_mpullback_eq_id
    {f : M → M'} {g : M' → M}
    (hf : ∀ x, (mfderiv I I' f x).IsInvertible)
    (hg : ∀ x, (mfderiv I' I g x).IsInvertible)
    (hfg : ∀ x, g (f x) = x)
    (hgf : ∀ x', f (g x') = x') :
    ∀ V : ∀ x : M, TangentSpace I x,
      VectorField.mpullback I I' f
        (VectorField.mpullback I' I g V)
      = V := by
  sorry

/-! ### Interaction with `TangentBundle` and coordinate charts -/

lemma VectorField.mpullbackWithin_eq_tangentMapWithin
    (f : M → M') (s : Set M)
    (V : ∀ x : M', TangentSpace I' x)
    (x : M) :
    VectorField.mpullbackWithin I I' f V s x
      = (mfderivWithin I I' f s x).inverse (V (f x)) := by
  -- explicit restatement useful for rewriting
  sorry

lemma VectorField.mpullback_eq_tangentMap
    (f : M → M') (V : ∀ x : M', TangentSpace I' x) (x : M) :
    VectorField.mpullback I I' f V x
      = (mfderiv I I' f x).inverse (V (f x)) := by
  sorry

lemma VectorField.extChartAt_mpullback
    (x : M) (V : ∀ x : M, TangentSpace I x) :
    VectorField.mpullback 𝓘(𝕜, E) I (extChartAt I x).symm
      (VectorField.mpullback I 𝓘(𝕜, E) (extChartAt I x) V) x
      = V x := by
  sorry

lemma VectorField.mpullback_extChartAt_symm_apply
    (x : M) (V : ∀ y : M, TangentSpace I y) (y : M) :
    VectorField.mpullback 𝓘(𝕜, E) I (extChartAt I x).symm
      (VectorField.mpullback I 𝓘(𝕜, E) (extChartAt I x) V) y
      = V y := by
  sorry

lemma VectorField.mpullback_extChartAt_target
    (x : M) (V : ∀ y : M, TangentSpace I y) :
    ∀ᶠ y in 𝓝 x,
      y ∈ (chartAt H x).source
      → VectorField.mpullback I 𝓘(𝕜, E) (extChartAt I x) V y
        ∈ (TangentSpace I).trivializationAt x).baseSet := by
  sorry

/-! ### Smoothness of various constructions on vector fields -/

lemma MDifferentiableWithinAt.mpullbackWithin_vectorField_id
    {s : Set M} {x : M}
    (hV : MDifferentiableWithinAt I I.tangent
      (fun y : M => (V y : TangentBundle I M)) s x) :
    MDifferentiableWithinAt I I.tangent
      (fun y : M =>
        (VectorField.mpullbackWithin I I (id : M → M) V s y :
          TangentBundle I M)) s x := by
  sorry

lemma MDifferentiableAt.mpullback_vectorField_id
    {x : M}
    (hV : MDifferentiableAt I I.tangent
      (fun y : M => (V y : TangentBundle I M)) x) :
    MDifferentiableAt I I.tangent
      (fun y : M =>
        (VectorField.mpullback I I (id : M → M) V y :
          TangentBundle I M)) x := by
  sorry

lemma MDifferentiableOn.mpullback_vectorField_id
    {s : Set M}
    (hV : MDifferentiableOn I I.tangent
      (fun y : M => (V y : TangentBundle I M)) s) :
    MDifferentiableOn I I.tangent
      (fun y : M =>
        (VectorField.mpullback I I (id : M → M) V y :
          TangentBundle I M)) s := by
  sorry

lemma ContMDiffWithinAt.mpullbackWithin_vectorField_id
    {s : Set M} {x : M}
    (hV : ContMDiffWithinAt I I.tangent n
      (fun y : M => (V y : TangentBundle I M)) s x) :
    ContMDiffWithinAt I I.tangent n
      (fun y : M =>
        (VectorField.mpullbackWithin I I (id : M → M) V s y :
          TangentBundle I M)) s x := by
  sorry

lemma ContMDiffAt.mpullback_vectorField_id
    {x : M}
    (hV : ContMDiffAt I I.tangent n
      (fun y : M => (V y : TangentBundle I M)) x) :
    ContMDiffAt I I.tangent n
      (fun y : M =>
        (VectorField.mpullback I I (id : M → M) V y :
          TangentBundle I M)) x := by
  sorry

lemma ContMDiffOn.mpullback_vectorField_id
    {s : Set M}
    (hV : ContMDiffOn I I.tangent n
      (fun y : M => (V y : TangentBundle I M)) s) :
    ContMDiffOn I I.tangent n
      (fun y : M =>
        (VectorField.mpullback I I (id : M → M) V y :
          TangentBundle I M)) s := by
  sorry

lemma ContMDiff.mpullback_vectorField_id
    (hV : ContMDiff I I.tangent n
      (fun y : M => (V y : TangentBundle I M))) :
    ContMDiff I I.tangent n
      (fun y : M =>
        (VectorField.mpullback I I (id : M → M) V y :
          TangentBundle I M)) := by
  sorry

/-! ### Interaction with restrictions to sets -/

lemma VectorField.mpullbackWithin_restrict
    (f : M → M') (V : ∀ x : M', TangentSpace I' x) (s t : Set M) :
    VectorField.mpullbackWithin I I' f V (s ∩ t)
      = VectorField.mpullbackWithin I I' f V s
        ∘ (fun x => x) := by
  sorry

lemma VectorField.mpullbackWithin_inter
    (f : M → M') (V : ∀ x : M', TangentSpace I' x) (s t : Set M) :
    VectorField.mpullbackWithin I I' f V (s ∩ t)
      = fun x => VectorField.mpullbackWithin I I' f V s x := by
  sorry

lemma VectorField.mpullbackWithin_mono
    {f : M → M'} {V : ∀ x : M', TangentSpace I' x} {s t : Set M}
    (hst : s ⊆ t) :
    (fun x => VectorField.mpullbackWithin I I' f V s x)
      = fun x => VectorField.mpullbackWithin I I' f V t x := by
  sorry

/-! ### Equality and injectivity results for mpullback -/

lemma VectorField.mpullbackWithin_injective
    (f : M → M') (s : Set M)
    (hder : ∀ x ∈ s, (mfderivWithin I I' f s x).IsInvertible) :
    Function.Injective
      (fun V : (∀ x : M', TangentSpace I' x) =>
        VectorField.mpullbackWithin I I' f V s) := by
  sorry

lemma VectorField.mpullback_injective
    (f : M → M')
    (hder : ∀ x, (mfderiv I I' f x).IsInvertible) :
    Function.Injective
      (fun V : (∀ x : M', TangentSpace I' x) =>
        VectorField.mpullback I I' f V) := by
  sorry

lemma VectorField.eq_of_mpullback_eq
    {f : M → M'}
    {V W : ∀ x : M', TangentSpace I' x}
    (hder : ∀ x, (mfderiv I I' f x).IsInvertible)
    (hV : VectorField.mpullback I I' f V
          = VectorField.mpullback I I' f W) :
    V = W := by
  sorry

lemma VectorField.eq_of_mpullbackWithin_eq
    {f : M → M'} {s : Set M}
    {V W : ∀ x : M', TangentSpace I' x}
    (hder : ∀ x ∈ s, (mfderivWithin I I' f s x).IsInvertible)
    (hV : VectorField.mpullbackWithin I I' f V s
          = VectorField.mpullbackWithin I I' f W s) :
    V = W := by
  sorry

/-! ### Compatibility with constant vector fields on vector spaces -/

lemma VectorField.mpullback_const_vectorSpace
    {f : E → E'} {v : E'} :
    VectorField.mpullback 𝓘(𝕜, E) 𝓘(𝕜, E') f (fun _ => v)
      = fun x => (fderiv 𝕜 f x).inverse v := by
  sorry

lemma VectorField.mpullbackWithin_const_vectorSpace
    {f : E → E'} {v : E'} {s : Set E} :
    VectorField.mpullbackWithin 𝓘(𝕜, E) 𝓘(𝕜, E') f (fun _ => v) s
      = fun x => (fderivWithin 𝕜 f s x).inverse v := by
  sorry

lemma VectorField.mpullback_linearMap
    (A : E →L[𝕜] E') :
    VectorField.mpullback 𝓘(𝕜, E) 𝓘(𝕜, E') A
      (fun x => A (0 : E')) = fun x => 0 := by
  sorry

/-! ### Interaction with flows of vector fields (schematic) -/

lemma VectorField.mpullback_flow_eq
    (f : M → M') (V' : ∀ x : M', TangentSpace I' x)
    (φ : ℝ → M' → M') (ψ : ℝ → M → M)
    (hflowV' : ∀ t, True)
    (hflowV : ∀ t, True) :
    True := by
  /- placeholder lemma about pullback commuting with flows -/
  sorry

/-! ### Tangent map properties without explicit pullback -/

lemma TangentMapWithin.comp_eq_mfderivWithin
    (f : M → M') (g : M' → M'') (s : Set M) (x : M) :
    (mfderivWithin I I'' (g ∘ f) s x)
      = (mfderivWithin I' I'' g (f ⁻¹' s ∩ range f) (f x)).comp
          (mfderivWithin I I' f s x) := by
  sorry

lemma TangentMap.comp_eq_mfderiv
    (f : M → M') (g : M' → M'') (x : M) :
    (mfderiv I I'' (g ∘ f) x)
      = (mfderiv I' I'' g (f x)).comp (mfderiv I I' f x) := by
  sorry

/-! ### Misc interaction with `UniqueMDiffOn` and `mfderivWithin` -/

lemma UniqueMDiffOn.mfderivWithin_eq_mfderiv
    {s : Set M} (hs : UniqueMDiffOn I s) {x : M}
    (hx : x ∈ s) (f : M → M') :
    mfderivWithin I I' f s x = mfderiv I I' f x := by
  sorry

lemma UniqueMDiffOn.mfderivWithin_eq_mfderiv_inter
    {s t : Set M} (hs : UniqueMDiffOn I s) {x : M}
    (hx : x ∈ s ∩ t) (f : M → M') :
    mfderivWithin I I' f (s ∩ t) x = mfderivWithin I I' f s x := by
  sorry

/-! ### Extensionality lemmas for vector fields -/

lemma VectorField.ext_tangentBundle
    {V W : ∀ x : M, TangentSpace I x}
    (h : (fun x => (V x : TangentBundle I M))
        = fun x => (W x : TangentBundle I M)) :
    V = W := by
  sorry

lemma VectorField.ext_on
    {V W : ∀ x : M, TangentSpace I x} {s : Set M}
    (h : ∀ x ∈ s, V x = W x)
    (hcon : IsConnected s) :
    V = W := by
  sorry

/-! ### Compatibility with products of manifolds -/

lemma VectorField.mpullback_prod
    {f₁ : M → M'} {f₂ : M → M''}
    {V₁ : ∀ x : M', TangentSpace I' x}
    {V₂ : ∀ x : M'', TangentSpace I'' x} :
    (fun x =>
      (VectorField.mpullback I I' f₁ V₁ x,
       VectorField.mpullback I I'' f₂ V₂ x)) =
    VectorField.mpullback I (I'.prod I'')
      (fun x => (f₁ x, f₂ x))
      (fun p => (V₁ p.1, V₂ p.2)) := by
  sorry

lemma VectorField.mpullbackWithin_prod
    {f₁ : M → M'} {f₂ : M → M''} {s : Set M}
    {V₁ : ∀ x : M', TangentSpace I' x}
    {V₂ : ∀ x : M'', TangentSpace I'' x} :
    (fun x =>
      (VectorField.mpullbackWithin I I' f₁ V₁ s x,
       VectorField.mpullbackWithin I I'' f₂ V₂ s x)) =
    VectorField.mpullbackWithin I (I'.prod I'')
      (fun x => (f₁ x, f₂ x))
      (fun p => (V₁ p.1, V₂ p.2)) s := by
  sorry

/-! ### Compatibility with restrictions to submanifolds (schematic) -/

variable {K : Type*} [TopologicalSpace K]
variable {IK : ModelWithCorners 𝕜 E K}
variable {N : Type*} [TopologicalSpace N] [ChartedSpace K N]

lemma VectorField.mpullback_subtype_val
    {f : N → M} {V : ∀ x : M, TangentSpace I x} :
    True := by
  /- placeholder for pullback along an embedding into a larger manifold -/
  sorry