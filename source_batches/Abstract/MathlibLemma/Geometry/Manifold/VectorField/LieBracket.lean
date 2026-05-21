import Mathlib

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
variable {G : Type*} [NormedAddCommGroup G] [NormedSpace 𝕜 G]
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace 𝕜 H]
variable {X : Type*} [TopologicalSpace X]
variable {Y : Type*} [TopologicalSpace Y]
variable {Z : Type*} [TopologicalSpace Z]

variable {ι : Type*}

/-! ## Basic filter / topology lemmas -/

lemma Filter.eventuallyEq_nhds_nhds_iff {α : Type*} [TopologicalSpace α]
    {x y : α} {f g : α → β} :
    f =ᶠ[𝓝 x ⊓ 𝓝 y] g ↔
      (f =ᶠ[𝓝 x] g) ∧ (f =ᶠ[𝓝 y] g) := by
  sorry

lemma Filter.Eventually.filter_mono_inter_left {α : Type*} {l₁ l₂ l₃ : Filter α}
    {p : α → Prop}
    (h : Filter.Eventually p (l₁ ⊓ l₂)) (hle : l₁ ≤ l₃) :
    Filter.Eventually p (l₃ ⊓ l₂) := by
  sorry

lemma IsClosed.exists_closed_subset_nhds {α : Type*} [TopologicalSpace α]
    {s : Set α} (hs : IsClosed s) {x : α} (hx : x ∈ closure s) :
    ∃ t ⊆ s, IsClosed t ∧ x ∈ interior t := by
  sorry

lemma IsOpen.exists_open_subset_closure {α : Type*} [TopologicalSpace α]
    {s : Set α} (hs : IsOpen s) :
    ∀ x ∈ closure s, ∃ t, IsOpen t ∧ x ∈ t ∧ t ⊆ closure s := by
  sorry

lemma nhdsWithin_inf_principal_nhdsWithin {α : Type*} [TopologicalSpace α]
    (s t : Set α) (x : α) :
    𝓝[s] x ⊓ 𝓟 t = 𝓝[s ∩ t] x ⊓ 𝓟 t := by
  sorry

lemma nhdsWithin_prod_eq {α β : Type*} [TopologicalSpace α] [TopologicalSpace β]
    (s : Set α) (t : Set β) (x : α) (y : β) :
    𝓝[s ×ˢ t] (x, y) = 𝓝[s] x ×ˢ 𝓝[t] y := by
  sorry

lemma IsClosed.mem_of_tendsto_nhds {α : Type*} [TopologicalSpace α]
    {l : Filter β} {f : β → α} {x : α}
    (hf : Tendsto f l (𝓝 x)) {s : Set α} (hs : IsClosed s)
    (hfs : ∀ᶠ n in l, f n ∈ s) :
    x ∈ s := by
  sorry

lemma continuousAt_of_locally_constant_nhds {α β : Type*} [TopologicalSpace α]
    [TopologicalSpace β] {x : α} {f : α → β}
    (h : ∀ᶠ y in 𝓝 x, ∀ z ∈ 𝓝 x, f z = f y) :
    ContinuousAt f x := by
  sorry

/-! ## Differential calculus (vector-space level) -/

open scoped Topology

lemma HasFDerivAt.comp_hasFDerivAt'
    {f : E → F} {g : F → G} {x : E}
    {f' : E →L[𝕜] F} {g' : F →L[𝕜] G}
    (hg : HasFDerivAt g g' (f x))
    (hf : HasFDerivAt f f' x)
    (hcom : g' ∘L f' = (g' ∘L f')) :
    HasFDerivAt (fun x ↦ g (f x)) (g' ∘L f') x := by
  sorry

lemma HasFDerivWithinAt.comp_left_nhdsWithin
    {f : E → F} {g : F → G} {s : Set E} {x : E}
    {f' : E →L[𝕜] F} {g' : F →L[𝕜] G}
    (hg : HasFDerivAt g g' (f x))
    (hf : HasFDerivWithinAt f f' s x)
    (hfs : f ⁻¹' interior (range g') ∈ 𝓝[s] x) :
    HasFDerivWithinAt (fun x ↦ g (f x)) (g' ∘L f') s x := by
  sorry

lemma ContDiff.closure_subset_preimage {n : WithTop ℕ} {f : E → F}
    (hf : ContDiff 𝕜 n f) (s : Set F) :
    closure (f ⁻¹' interior s) ⊆ f ⁻¹' closure s := by
  sorry

lemma ContDiffWithinAt.snd_fderiv_isSymm
    {s : Set E} {x : E} {n : WithTop ℕ}
    (hf : ContDiffWithinAt 𝕜 n f s x) (hn : (2 : WithTop ℕ) ≤ n)
    (hxs : x ∈ closure (interior s)) (hs : UniqueDiffWithinAt 𝕜 s x) :
    IsSymmSndFDerivWithinAt 𝕜 f s x := by
  sorry

lemma IsSymmSndFDerivWithinAt.comp'
    {f : E → F} {g : F → G} {s : Set E} {x : E}
    (hf : IsSymmSndFDerivWithinAt 𝕜 f s x)
    (hg : IsSymmSndFDerivAt 𝕜 g (f x))
    (hs : UniqueDiffWithinAt 𝕜 s x) :
    IsSymmSndFDerivWithinAt 𝕜 (fun y ↦ g (f y)) s x := by
  sorry

lemma IsSymmSndFDerivWithinAt.congr_preimage_inter
    {f : E → F} {s t : Set E} {x : E}
    (hf : IsSymmSndFDerivWithinAt 𝕜 f s x)
    (hte : t ∈ 𝓝 x) :
    IsSymmSndFDerivWithinAt 𝕜 f (s ∩ t) x := by
  sorry

lemma mfderiv_eq_zero_of_locally_const {f : E → F} {x : E}
    (hf : ∀ᶠ y in 𝓝 x, ∀ z, f z = f y) :
    mfderiv 𝓘(𝕜, E) 𝓘(𝕜, F) f x = 0 := by
  sorry

lemma mfderivWithin_eq_zero_of_locally_const {s : Set E} {f : E → F} {x : E}
    (hf : ∀ᶠ y in 𝓝[s] x, ∀ z ∈ s, f z = f y) :
    mfderivWithin 𝓘(𝕜, E) 𝓘(𝕜, F) f s x = 0 := by
  sorry

lemma mfderivWithin_comp_chart_eq_mfderiv {E H : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [TopologicalSpace H] {I : ModelWithCorners 𝕜 E H}
    {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    (x : M) :
    mfderivWithin I 𝓘(𝕜, E) (extChartAt I x) (extChartAt I x).source x =
      mfderiv I 𝓘(𝕜, E) (extChartAt I x) x := by
  sorry

/-! ## Manifold and chart lemmas -/

variable {M : Type*} [TopologicalSpace M]
variable {N : Type*} [TopologicalSpace N]
variable {H₁ : Type*} [TopologicalSpace H₁]
variable {E₁ : Type*} [NormedAddCommGroup E₁] [NormedSpace 𝕜 E₁]
variable {I : ModelWithCorners 𝕜 E₁ H₁}
variable [ChartedSpace H₁ M]

lemma extChartAt_preimage_closedBall_subset
    (x : M) (r : ℝ) :
    (extChartAt I x).symm ⁻¹' Metric.closedBall (extChartAt I x x) r ⊆ (extChartAt I x).target := by
  sorry

lemma extChartAt_image_closedBall_subset
    (x : M) (r : ℝ) :
    (extChartAt I x) '' Metric.closedBall x r ⊆ Metric.closedBall (extChartAt I x x) r := by
  sorry

lemma extChartAt_symm_image_closedBall_subset
    (x : M) (r : ℝ) :
    (extChartAt I x).symm '' Metric.closedBall (extChartAt I x x) r ⊆ Metric.closedBall x r := by
  sorry

lemma extChartAt_source_closedBall_nhds
    (x : M) :
    Metric.closedBall x 1 ⊆ (extChartAt I x).source := by
  sorry

lemma extChartAt_symm_closedBall_nhds
    (x : M) :
    Metric.closedBall (extChartAt I x x) 1 ⊆ (extChartAt I x).target := by
  sorry

lemma extChartAt_symm_image_subset_preimage
    (x : M) (s : Set H₁) :
    (extChartAt I x).symm '' (s ∩ (extChartAt I x).source) ⊆
      (extChartAt I x) ⁻¹' s := by
  sorry

lemma uniqueMDiffOn_preimage_chart
    (x : M) (s : Set H₁) (hs : UniqueDiffOn 𝕜 s) :
    UniqueMDiffOn I ((extChartAt I x).symm ⁻¹' s ∩ (extChartAt I x).target) := by
  sorry

lemma uniqueMDiffOn_chart_preimage
    (x : M) (s : Set M) (hs : UniqueMDiffOn I s) :
    UniqueDiffOn 𝕜 ((extChartAt I x) '' (s ∩ (extChartAt I x).source)) := by
  sorry

lemma contMDiffOn_of_contMDiffWithinAt
    {n : WithTop ℕ} {s : Set M} {f : M → N}
    [ChartedSpace H₁ N]
    (h : ∀ x ∈ s, ContMDiffWithinAt I I n f s x)
    (hs : IsOpen s) :
    ContMDiffOn I I n f s := by
  sorry

lemma contMDiffOn_of_contMDiffAt
    {n : WithTop ℕ} {f : M → N}
    [ChartedSpace H₁ N]
    (h : ∀ x, ContMDiffAt I I n f x) :
    ContMDiff I I n f := by
  sorry

lemma contMDiffWithinAt_const_of_subsingleton
    {n : WithTop ℕ} {s : Set M} {f : M → N}
    [Subsingleton N] (x : M) :
    ContMDiffWithinAt I I n f s x := by
  sorry

/-! ## Tangent bundles and vector fields -/

open Manifold

variable {I' : ModelWithCorners 𝕜 E₁ H₁}
variable [IsManifold I 2 M]

lemma TangentSpace.ext_chartAt_eq_top (x : M) :
    (TangentSpace I x ≃L[𝕜] E₁) := by
  sorry

lemma VectorField.mapply_eq_mfderiv
    {V : Π x : M, TangentSpace I x} {x : M}
    (hV : MDifferentiableAt I I.tangent (fun x ↦ (V x : TangentBundle I M)) x) :
    (V x) =
      (mfderiv I 𝓘(𝕜, E₁) (extChartAt I x) x).inverse
        (mfderivWithin 𝓘(𝕜, E₁) I (extChartAt I x).symm (range I)
          (extChartAt I x x) (V x)) := by
  sorry

lemma VectorField.mlieBracketWithin_eq_mlieBracket_of_subset
    {V W : Π x : M, TangentSpace I x}
    {s t : Set M} {x : M}
    (hst : s ⊆ t)
    (hs : UniqueMDiffWithinAt I s x)
    (hV : MDifferentiableWithinAt I I.tangent (fun x ↦ (V x : TangentBundle I M)) t x)
    (hW : MDifferentiableWithinAt I I.tangent (fun x ↦ (W x : TangentBundle I M)) t x) :
    VectorField.mlieBracketWithin I V W s x =
      VectorField.mlieBracketWithin I V W t x := by
  sorry

lemma VectorField.mlieBracketWithin_restrict
    {V W : Π x : M, TangentSpace I x}
    {s : Set M} (hs : IsOpen s) {x : M} (hx : x ∈ s) :
    VectorField.mlieBracketWithin I (fun y ↦ V y) (fun y ↦ W y) s x =
      VectorField.mlieBracket I V W x := by
  sorry

lemma VectorField.mlieBracketWithin_subsingleton
    [Subsingleton M]
    {V W : Π x : M, TangentSpace I x} {s : Set M} :
    VectorField.mlieBracketWithin I V W s = 0 := by
  sorry

lemma VectorField.mlieBracket_subsingleton
    [Subsingleton M]
    {V W : Π x : M, TangentSpace I x} :
    VectorField.mlieBracket I V W = 0 := by
  sorry

lemma VectorField.mlieBracketWithin_comp_chart_symm
    {V W : Π x : H₁, TangentSpace 𝓘(𝕜, E₁) x}
    (x₀ : M) (s : Set H₁) :
    VectorField.mlieBracketWithin 𝓘(𝕜, E₁) V W s (extChartAt I x₀ x₀) =
      VectorField.mlieBracketWithin I
        (fun x ↦ (VectorField.mpullback I 𝓘(𝕜, E₁) (extChartAt I x₀).symm V x))
        (fun x ↦ (VectorField.mpullback I 𝓘(𝕜, E₁) (extChartAt I x₀).symm W x))
        ((extChartAt I x₀).symm ⁻¹' s) x₀ := by
  sorry

lemma VectorField.mlieBracket_within_eq_of_support_disjoint
    {V W : Π x : M, TangentSpace I x} {s t : Set M} {x : M}
    (hVs : Support (fun x ↦ (V x : TangentBundle I M)) ⊆ s)
    (hWt : Support (fun x ↦ (W x : TangentBundle I M)) ⊆ t)
    (hdisj : Disjoint s t) :
    VectorField.mlieBracketWithin I V W (s ∪ t) x =
      VectorField.mlieBracketWithin I V W s x := by
  sorry

lemma VectorField.mlieBracketWithin_eq_zero_of_support_disjoint
    {V W : Π x : M, TangentSpace I x} {s : Set M}
    (hVs : Disjoint (Support (fun x ↦ (V x : TangentBundle I M))) s)
    (hWs : Disjoint (Support (fun x ↦ (W x : TangentBundle I M))) s) :
    ∀ x ∈ s, VectorField.mlieBracketWithin I V W s x = 0 := by
  sorry

lemma VectorField.mlieBracketWithin_antisymm
    {V W : Π x : M, TangentSpace I x} {s : Set M} :
    VectorField.mlieBracketWithin I V W s =
      - VectorField.mlieBracketWithin I W V s := by
  sorry

lemma VectorField.mlieBracket_linear_left
    {V₁ V₂ W : Π x : M, TangentSpace I x} {s : Set M}
    {x : M}
    (hV₁ : MDifferentiableWithinAt I I.tangent (fun x ↦ (V₁ x : TangentBundle I M)) s x)
    (hV₂ : MDifferentiableWithinAt I I.tangent (fun x ↦ (V₂ x : TangentBundle I M)) s x)
    (hW : MDifferentiableWithinAt I I.tangent (fun x ↦ (W x : TangentBundle I M)) s x)
    (hs : UniqueMDiffWithinAt I s x) :
    VectorField.mlieBracketWithin I (V₁ + V₂) W s x =
      VectorField.mlieBracketWithin I V₁ W s x +
      VectorField.mlieBracketWithin I V₂ W s x := by
  sorry

lemma VectorField.mlieBracket_linear_right
    {V W₁ W₂ : Π x : M, TangentSpace I x} {s : Set M} {x : M}
    (hV : MDifferentiableWithinAt I I.tangent (fun x ↦ (V x : TangentBundle I M)) s x)
    (hW₁ : MDifferentiableWithinAt I I.tangent (fun x ↦ (W₁ x : TangentBundle I M)) s x)
    (hW₂ : MDifferentiableWithinAt I I.tangent (fun x ↦ (W₂ x : TangentBundle I M)) s x)
    (hs : UniqueMDiffWithinAt I s x) :
    VectorField.mlieBracketWithin I V (W₁ + W₂) s x =
      VectorField.mlieBracketWithin I V W₁ s x +
      VectorField.mlieBracketWithin I V W₂ s x := by
  sorry

lemma VectorField.mlieBracketWithin_congr_nhds
    {V V' W W' : Π x : M, TangentSpace I x} {s : Set M} {x : M}
    (hV : V =ᶠ[𝓝[s] x] V') (hW : W =ᶠ[𝓝[s] x] W') :
    VectorField.mlieBracketWithin I V W s x =
      VectorField.mlieBracketWithin I V' W' s x := by
  sorry

lemma VectorField.mlieBracketWithin_eq_zero_of_eq_on
    {V W : Π x : M, TangentSpace I x} {s : Set M} {x : M}
    (hV : EqOn V (fun _ ↦ 0) s)
    (hW : EqOn W (fun _ ↦ 0) s)
    (hx : x ∈ s) :
    VectorField.mlieBracketWithin I V W s x = 0 := by
  sorry

lemma VectorField.mlieBracket_eq_zero_of_const
    {V W : Π x : M, TangentSpace I x}
    (hV : ∃ v, ∀ x, V x = v)
    (hW : ∃ w, ∀ x, W x = w)
    (hVdiff : MDifferentiable I I.tangent (fun x ↦ (V x : TangentBundle I M)))
    (hWdiff : MDifferentiable I I.tangent (fun x ↦ (W x : TangentBundle I M))) :
    VectorField.mlieBracket I V W = 0 := by
  sorry

lemma VectorField.mlieBracketWithin_eq_mlieBracket_of_isOpen
    {V W : Π x : M, TangentSpace I x} {s : Set M} {x : M}
    (hs : IsOpen s) (hx : x ∈ s) :
    VectorField.mlieBracketWithin I V W s x =
      VectorField.mlieBracket I V W x := by
  sorry

/-! ## Interaction with smooth maps / pullbacks -/

variable [ChartedSpace H₁ N] [IsManifold I 2 N]

lemma VectorField.mpullback_comp
    {f : M → N} {g : N → M}
    (V : Π x : M, TangentSpace I x)
    (hfg : g ∘ f = id)
    (hf : ContMDiff I I 2 f)
    (hg : ContMDiff I I 2 g) :
    VectorField.mpullback I I f (VectorField.mpullback I I g V) =
      V := by
  sorry

lemma VectorField.mpullback_id (V : Π x : M, TangentSpace I x) :
    VectorField.mpullback I I (fun x : M ↦ x) V = V := by
  sorry

lemma VectorField.mpullbackWithin_id (V : Π x : M, TangentSpace I x) (s : Set M) :
    VectorField.mpullbackWithin I I (fun x : M ↦ x) V s = V := by
  sorry

lemma VectorField.mpullbackWithin_comp_subset
    {f : M → N} {g : N → M} {s : Set M} {t : Set N}
    (hf : MapsTo f s t) (hg : MapsTo g t s)
    (V : Π x : M, TangentSpace I x) :
    VectorField.mpullbackWithin I I g
      (VectorField.mpullbackWithin I I f V s) t =
      VectorField.mpullbackWithin I I (fun x ↦ x) V s := by
  sorry

lemma VectorField.mlieBracket_mpullback_comm
    {f : M → N} {V W : Π x : N, TangentSpace I x} {x : M}
    (hV : MDifferentiableAt I I.tangent (fun x ↦ (V x : TangentBundle I N)) (f x))
    (hW : MDifferentiableAt I I.tangent (fun x ↦ (W x : TangentBundle I N)) (f x))
    (hf : ContMDiffAt I I 3 f x) :
    VectorField.mpullback I I f (VectorField.mlieBracket I V W) x =
      VectorField.mlieBracket I
        (VectorField.mpullback I I f V)
        (VectorField.mpullback I I f W) x := by
  sorry

/-! ## Jacobi identity variants -/

lemma VectorField.leibniz_identity_mlieBracketWithin_cyclic
    {U V W : Π x : M, TangentSpace I x} {s : Set M} {x : M}
    (hs : UniqueMDiffOn I s)
    (hx : x ∈ s) (h's : x ∈ closure (interior s))
    (hU : ContMDiffWithinAt I I.tangent (minSmoothness 𝕜 2)
      (fun x ↦ (U x : TangentBundle I M)) s x)
    (hV : ContMDiffWithinAt I I.tangent (minSmoothness 𝕜 2)
      (fun x ↦ (V x : TangentBundle I M)) s x)
    (hW : ContMDiffWithinAt I I.tangent (minSmoothness 𝕜 2)
      (fun x ↦ (W x : TangentBundle I M)) s x) :
    VectorField.mlieBracketWithin I U (VectorField.mlieBracketWithin I V W s) s x +
      VectorField.mlieBracketWithin I V (VectorField.mlieBracketWithin I W U s) s x +
      VectorField.mlieBracketWithin I W (VectorField.mlieBracketWithin I U V s) s x = 0 := by
  sorry

lemma VectorField.leibniz_identity_mlieBracket_cyclic
    {U V W : Π x : M, TangentSpace I x}
    (hU : ContMDiff I I.tangent (minSmoothness 𝕜 2) (fun x ↦ (U x : TangentBundle I M)))
    (hV : ContMDiff I I.tangent (minSmoothness 𝕜 2) (fun x ↦ (V x : TangentBundle I M)))
    (hW : ContMDiff I I.tangent (minSmoothness 𝕜 2) (fun x ↦ (W x : TangentBundle I M))) :
    VectorField.mlieBracket I U (VectorField.mlieBracket I V W) +
      VectorField.mlieBracket I V (VectorField.mlieBracket I W U) +
      VectorField.mlieBracket I W (VectorField.mlieBracket I U V) = 0 := by
  sorry

/-! ## Integration curves (very sketchy API stubs) -/

variable [CompleteSpace E₁]

lemma exists_integral_curve_of_vectorField
    {V : Π x : M, TangentSpace I x}
    (hV : ContMDiff I I.tangent 1 (fun x ↦ (V x : TangentBundle I M)))
    (x₀ : M) :
    ∃ (γ : ℝ → M), γ 0 = x₀ ∧
      ∀ t, (VectorField.mpullback I 𝓘(𝕜, E₁) (extChartAt I x₀) V) (γ t)
        = (mfderiv I 𝓘(𝕜, E₁) (extChartAt I x₀) (γ t)) (deriv γ t) := by
  sorry

lemma integral_curve_unique
    {V : Π x : M, TangentSpace I x}
    (hV : ContMDiff I I.tangent 1 (fun x ↦ (V x : TangentBundle I M)))
    {γ₁ γ₂ : ℝ → M} {x₀ : M}
    (hγ₁ : γ₁ 0 = x₀)
    (hγ₂ : γ₂ 0 = x₀)
    (hODE₁ : ∀ t,
      (VectorField.mpullback I 𝓘(𝕜, E₁) (extChartAt I x₀) V) (γ₁ t)
        = (mfderiv I 𝓘(𝕜, E₁) (extChartAt I x₀) (γ₁ t)) (deriv γ₁ t))
    (hODE₂ : ∀ t,
      (VectorField.mpullback I 𝓘(𝕜, E₁) (extChartAt I x₀) V) (γ₂ t)
        = (mfderiv I 𝓘(𝕜, E₁) (extChartAt I x₀) (γ₂ t)) (deriv γ₂ t)) :
    γ₁ = γ₂ := by
  sorry