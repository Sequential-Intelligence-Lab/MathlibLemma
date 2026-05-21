import Mathlib

theorem lp.inner_single_left_real {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)] [∀ i, NormedAddCommGroup (G i)]
    [∀ i, InnerProductSpace ℝ (G i)] [DecidableEq ι]
    (i : ι) (a : G i) (f : lp G 2) :
    ⟪lp.single 2 i a, f⟫_ℝ = ⟪a, f i⟫_ℝ := by
  sorry

theorem lp.inner_single_right_real {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)] [∀ i, NormedAddCommGroup (G i)]
    [∀ i, InnerProductSpace ℝ (G i)] [DecidableEq ι]
    (i : ι) (a : G i) (f : lp G 2) :
    ⟪f, lp.single 2 i a⟫_ℝ = ⟪f i, a⟫_ℝ := by
  sorry

theorem lp.inner_eq_zero_of_orthogonal_support {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*} [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    [DecidableEq ι] {f g : lp G 2} (h : Disjoint (Function.support f) (Function.support g)) :
    ⟪f, g⟫ = (0 : 𝕜) := by
  sorry

theorem lp.inner_symm_iff_real_inner_eq {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)] [∀ i, NormedAddCommGroup (G i)]
    [∀ i, InnerProductSpace ℝ (G i)] (f g : lp G 2) :
    ⟪f, g⟫_ℝ = ⟪g, f⟫_ℝ := by
  sorry

theorem lp.inner_single_single [DecidableEq ι] {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*} [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (i j : ι) (x : G i) (y : G j) :
    ⟪lp.single 2 i x, lp.single 2 j y⟫ = if h : i = j then ⟪cast (by subst h) x, y⟫ else 0 := by
  sorry

theorem lp.inner_eq_tsum_real {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)] [∀ i, NormedAddCommGroup (G i)]
    [∀ i, InnerProductSpace ℝ (G i)] (f g : lp G 2) :
    ⟪f, g⟫_ℝ = ∑' i, ⟪f i, g i⟫_ℝ := by
  sorry

theorem lp.inner_eq_integral_finset {ι 𝕜 : Type*} [Fintype ι] [RCLike 𝕜]
    {G : ι → Type*} [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f g : lp G 2) :
    ⟪f, g⟫ = ∑ i, ⟪f i, g i⟫ := by
  sorry

theorem lp.inner_map_isometry {ι 𝕜 : Type*} [RCLike 𝕜]
    {G G' : ι → Type*} [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    [∀ i, NormedAddCommGroup (G' i)] [∀ i, InnerProductSpace 𝕜 (G' i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] G' i) (f g : lp G 2) :
    ⟪fun i => V i (f i), fun i => V i (g i)⟫ = ⟪f, g⟫ := by
  sorry

theorem lp.inner_eq_zero_iff {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*} [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f g : lp G 2) :
    ⟪f, g⟫ = 0 ↔ ∑' i, ⟪f i, g i⟫ = 0 := by
  sorry

theorem lp.orthogonal_singleton_iff {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*} [DecidableEq ι]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : lp G 2) (i : ι) (x : G i) :
    ⟪f, lp.single 2 i x⟫ = 0 ↔ ⟪f i, x⟫ = 0 := by
  sorry

theorem lp.inner_tsum_left {ι κ 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : κ → lp G 2) (g : lp G 2)
    (hf : Summable fun k => f k) :
    ⟪∑' k, f k, g⟫ = ∑' k, ⟪f k, g⟫ := by
  sorry

theorem lp.inner_tsum_right {ι κ 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : lp G 2) (g : κ → lp G 2)
    (hg : Summable fun k => g k) :
    ⟪f, ∑' k, g k⟫ = ∑' k, ⟪f, g k⟫ := by
  sorry

theorem lp.inner_induction_on_support {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [DecidableEq ι]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (p : lp G 2 → Prop)
    (h0 : p 0)
    (hs : ∀ i x f, i ∉ Function.support f → p f → p (lp.single 2 i x + f))
    (f : lp G 2) :
    p f := by
  sorry

theorem lp.inner_nonneg_real_self {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)] [∀ i, NormedAddCommGroup (G i)]
    [∀ i, InnerProductSpace ℝ (G i)] (f : lp G 2) :
    0 ≤ ⟪f, f⟫_ℝ := by
  sorry

theorem lp.inner_self_eq_norm_sq {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : lp G 2) :
    ⟪f, f⟫ = (‖f‖ ^ 2 : ℝ) := by
  sorry

theorem OrthogonalFamily.linearIsometry_inner_eq_tsum {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E) (hV : OrthogonalFamily 𝕜 G V)
    (f g : lp G 2) :
    ⟪hV.linearIsometry f, hV.linearIsometry g⟫
      = ∑' i, ⟪V i (f i), V i (g i)⟫ := by
  sorry

theorem OrthogonalFamily.linearIsometry_isometry_on_finite_support
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    [DecidableEq ι]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : OrthogonalFamily 𝕜 G V)
    (f : ∀ᶠ i in Filter.cofinite, True → G i) :
    True := by
  sorry

theorem OrthogonalFamily.linearIsometry_comp_repr
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : OrthogonalFamily 𝕜 G V)
    (W : ∀ i, G i ≃ₗᵢ[𝕜] G i) :
    True := by
  sorry

theorem OrthogonalFamily.summable_inner_linearIsometry
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : OrthogonalFamily 𝕜 G V)
    (f g : lp G 2) :
    Summable fun i => ⟪V i (f i), V i (g i)⟫ := by
  sorry

theorem IsHilbertSum.linearIsometryEquiv_inner
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : IsHilbertSum 𝕜 G V) (x y : E) :
    ⟪hV.linearIsometryEquiv x, hV.linearIsometryEquiv y⟫
      = ⟪x, y⟫ := by
  sorry

theorem IsHilbertSum.linearIsometryEquiv_symm_inner
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : IsHilbertSum 𝕜 G V) (f g : lp G 2) :
    ⟪hV.linearIsometryEquiv.symm f, hV.linearIsometryEquiv.symm g⟫
      = ⟪f, g⟫ := by
  sorry

theorem IsHilbertSum.comp_linearIsometryEquiv
    {ι ι' 𝕜 : Type*} [RCLike 𝕜]
    {E E' : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup E'] [InnerProductSpace 𝕜 E'] [CompleteSpace E']
    {G : ι → Type*} {G' : ι' → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    [∀ i', NormedAddCommGroup (G' i')] [∀ i', InnerProductSpace 𝕜 (G' i')]
    (V : ∀ i, G i →ₗᵢ[𝕜] E) (V' : ∀ i', G' i' →ₗᵢ[𝕜] E')
    (hV : IsHilbertSum 𝕜 G V) (hV' : IsHilbertSum 𝕜 G' V') :
    True := by
  sorry

theorem IsHilbertSum.linearIsometryEquiv_comp_orthogonalProjection
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : IsHilbertSum 𝕜 G V)
    (i : ι) (x : E) :
    True := by
  sorry

theorem IsHilbertSum.linearIsometryEquiv_symm_single_coord
    {ι 𝕜 : Type*} [DecidableEq ι] [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    (G : ι → Type*) [∀ i, NormedAddCommGroup (G i)]
    [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E) (hV : IsHilbertSum 𝕜 G V)
    (i : ι) (x : G i) :
    True := by
  sorry

theorem IsHilbertSum.eq_iff_inner_eq
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E) (hV : IsHilbertSum 𝕜 G V)
    (x y : E) :
    (x = y) ↔ (∀ f : lp G 2, ⟪hV.linearIsometryEquiv x, f⟫ = ⟪hV.linearIsometryEquiv y, f⟫) := by
  sorry

theorem IsHilbertSum.summable_inner_coord
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : IsHilbertSum 𝕜 G V) (x y : E) :
    Summable fun i => ⟪x, V i (Classical.choice (Classical.decEq (G i)) 0)⟫ * 0 := by
  sorry

theorem IsHilbertSum.span_range_eq_top
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : IsHilbertSum 𝕜 G V) :
    (span 𝕜 (⋃ i, Set.range (V i))).topologicalClosure = ⊤ := by
  sorry

theorem IsHilbertSum.orthogonalFamily_orthonormal
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E) (hV : IsHilbertSum 𝕜 G V)
    (i : ι) :
    Orthonormal 𝕜 fun x : G i => V i x := by
  sorry

theorem HilbertBasis.repr_isometry {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    Isometry b.repr := by
  sorry

theorem HilbertBasis.repr_symm_isometry {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    Isometry b.repr.symm := by
  sorry

theorem HilbertBasis.repr_inner_eq_dotProduct
    {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) :
    ⟪x, y⟫ = ∑ i, (b.repr x i) * conj (b.repr y i) := by
  sorry

theorem HilbertBasis.repr_orthonormal
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    Orthonormal 𝕜 fun i => b i := by
  sorry

theorem HilbertBasis.repr_norm_eq_l2_norm
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x : E) :
    ‖b.repr x‖ = ‖x‖ := by
  sorry

theorem HilbertBasis.repr_symm_norm_eq_l2_norm
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (f : ℓ²(ι, 𝕜)) :
    ‖b.repr.symm f‖ = ‖f‖ := by
  sorry

theorem HilbertBasis.repr_surjective
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    Function.Surjective b.repr := by
  sorry

theorem HilbertBasis.repr_injective
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    Function.Injective b.repr := by
  sorry

theorem HilbertBasis.repr_single_coord
    {ι 𝕜 : Type*} [DecidableEq ι] [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (i j : ι) :
    b.repr (b j) i = (if i = j then 1 else 0) := by
  sorry

theorem HilbertBasis.repr_symm_coord
    {ι 𝕜 : Type*} [DecidableEq ι] [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (f : ℓ²(ι, 𝕜)) :
    b.repr (b.repr.symm f) = f := by
  sorry

theorem HilbertBasis.comp_linearIsometryEquiv
    {ι κ 𝕜 : Type*} [RCLike 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (b : HilbertBasis ι 𝕜 E) (c : HilbertBasis κ 𝕜 F) :
    True := by
  sorry

theorem HilbertBasis.ext_fun
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b₁ b₂ : HilbertBasis ι 𝕜 E)
    (h : (b₁ : ι → E) = b₂) :
    b₁ = b₂ := by
  sorry

theorem HilbertBasis.exists_repr_eq_of_mem_span
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x : E)
    (hx : x ∈ span 𝕜 (Set.range (b : ι → E))) :
    True := by
  sorry

theorem HilbertBasis.repr_smul
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (c : 𝕜) (x : E) :
    b.repr (c • x) = c • b.repr x := by
  sorry

theorem HilbertBasis.repr_add
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) :
    b.repr (x + y) = b.repr x + b.repr y := by
  sorry

theorem HilbertBasis.repr_sub
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) :
    b.repr (x - y) = b.repr x - b.repr y := by
  sorry

theorem HilbertBasis.repr_zero
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    b.repr (0 : E) = 0 := by
  sorry

theorem HilbertBasis.repr_neg
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x : E) :
    b.repr (-x) = -b.repr x := by
  sorry

theorem HilbertBasis.repr_inner_left
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) (i : ι) :
    b.repr x i * conj (b.repr y i)
      = ⟪x, b i⟫ * ⟪b i, y⟫ := by
  sorry

theorem HilbertBasis.repr_apply_eq_inner
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x : E) (i : ι) :
    b.repr x i = ⟪b i, x⟫ := by
  sorry

theorem HilbertBasis.summable_repr_norm_sq
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x : E) :
    Summable fun i => ‖b.repr x i‖ ^ 2 := by
  sorry

theorem HilbertBasis.hasSum_norm_sq_eq_inner
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x : E) :
    HasSum (fun i => ‖b.repr x i‖ ^ 2) ‖x‖ ^ 2 := by
  sorry

theorem HilbertBasis.tsum_norm_sq_eq_norm_sq
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x : E) :
    ∑' i, ‖b.repr x i‖ ^ 2 = ‖x‖ ^ 2 := by
  sorry

theorem HilbertBasis.repr_hasSum
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x : E) :
    HasSum (fun i => b.repr x i • b i) x := by
  sorry

theorem HilbertBasis.repr_tsum
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x : E) :
    (∑' i, b.repr x i • b i) = x := by
  sorry

theorem HilbertBasis.inner_eq_tsum_repr
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) :
    ⟪x, y⟫ = ∑' i, ⟪x, b i⟫ * ⟪b i, y⟫ := by
  sorry

theorem HilbertBasis.hasSum_inner_left
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) :
    HasSum (fun i => ⟪x, b i⟫ * ⟪b i, y⟫) ⟪x, y⟫ := by
  sorry

theorem HilbertBasis.repr_orthogonalProjection
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [CompleteSpace E]
    {U : Submodule 𝕜 E} [CompleteSpace U]
    (b : HilbertBasis ι 𝕜 U) (x : E) (i : ι) :
    b.repr (U.orthogonalProjection x) i = ⟪b i, U.orthogonalProjection x⟫ := by
  sorry

theorem HilbertBasis.coe_injective'
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    : Function.Injective fun (b : HilbertBasis ι 𝕜 E) => (b : ι → E) := by
  sorry

theorem HilbertBasis.isHilbertSum_of_orthonormal
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) :
    IsHilbertSum 𝕜 (fun _ : ι => 𝕜) fun i => LinearIsometry.toSpanSingleton 𝕜 E
      (HilbertBasis.orthonormal b i) := by
  sorry

theorem HilbertBasis.restrict_scalars
    {ι 𝕜 𝕜' : Type*} [IsROrC 𝕜] [IsROrC 𝕜']
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedSpace 𝕜' E] [IsScalarTower 𝕜' 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    True := by
  sorry

theorem HilbertBasis.map_linearIsometryEquiv
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (b : HilbertBasis ι 𝕜 E) (e : E ≃ₗᵢ[𝕜] F) :
    HilbertBasis ι 𝕜 F := by
  sorry

theorem HilbertBasis.map_linearIsometryEquiv_apply
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (b : HilbertBasis ι 𝕜 E) (e : E ≃ₗᵢ[𝕜] F) (i : ι) :
    (HilbertBasis.map_linearIsometryEquiv b e : HilbertBasis ι 𝕜 F) i = e (b i) := by
  sorry

theorem HilbertBasis.isometry_of_eq_inner
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F]
    (b : HilbertBasis ι 𝕜 E) (c : HilbertBasis ι 𝕜 F)
    (h : ∀ i, ⟪b i, b i⟫ = ⟪c i, c i⟫) :
    True := by
  sorry

theorem HilbertBasis.exists_orthonormalBasis
    {ι 𝕜 : Type*} [Fintype ι] [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    ∃ B : OrthonormalBasis ι 𝕜 E, True := by
  sorry

theorem HilbertBasis.span_eq_top
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) :
    (span 𝕜 (Set.range (b : ι → E))).topologicalClosure = ⊤ := by
  sorry

theorem HilbertBasis.repr_single_one
    {ι 𝕜 : Type*} [DecidableEq ι] [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (i : ι) :
    b.repr (b i) = lp.single 2 i (1 : 𝕜) := by
  sorry

theorem HilbertBasis.repr_single
    {ι 𝕜 : Type*} [DecidableEq ι] [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (i : ι) (c : 𝕜) :
    b.repr (c • b i) = lp.single 2 i c := by
  sorry

theorem HilbertBasis.repr_apply_orthogonal_sum
    {ι 𝕜 : Type*} [DecidableEq ι] [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x : ℓ²(ι, 𝕜)) :
    b.repr (b.repr.symm x) = x := by
  sorry

theorem HilbertBasis.repr_symm_apply_orthonormal_sum
    {ι 𝕜 : Type*} [DecidableEq ι] [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x : E) :
    b.repr.symm (b.repr x) = x := by
  sorry

theorem HilbertBasis.orthogonalProjection_eq_tsum
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {U : Submodule 𝕜 E} [CompleteSpace U]
    (b : HilbertBasis ι 𝕜 U) (x : E) :
    U.orthogonalProjection x = ∑' i, ⟪(b i : E), x⟫ • (b i : E) := by
  sorry

theorem HilbertBasis.lp_equivLp
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    E ≃ₗᵢ[𝕜] ℓ²(ι, 𝕜) := by
  sorry

theorem HilbertBasis.comp_repr_eq
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) :
    b.repr.symm.toLinearIsometry.toLinearMap.comp b.repr.toLinearIsometry.toLinearMap
      = LinearIsometry.toContinuousLinearMap (LinearIsometry.refl 𝕜 E) := by
  sorry

theorem HilbertBasis.repr_apply_inner_self
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x : E) :
    ⟪x, x⟫ = ∑' i, ‖b.repr x i‖ ^ 2 := by
  sorry

theorem HilbertBasis.hilbertSum_equiv_lp
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E] :
    ∃ b : HilbertBasis ι 𝕜 E, True := by
  sorry

theorem HilbertBasis.repr_comp_isometry
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F]
    (b : HilbertBasis ι 𝕜 E) (c : HilbertBasis ι 𝕜 F)
    (e : E ≃ₗᵢ[𝕜] F) :
    True := by
  sorry

theorem lp.inner_nonneg_real {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace ℝ (G i)]
    (f : lp G 2) : 0 ≤ ⟪f, f⟫_ℝ := by
  sorry

theorem lp.inner_nonneg_real_iff_eq_zero {ι : Type*} {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace ℝ (G i)]
    (f : lp G 2) : ⟪f, f⟫_ℝ = 0 ↔ f = 0 := by
  sorry

theorem lp.inner_eq_zero_of_norm_eq_zero {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : lp G 2) (hf : ‖f‖ = 0) :
    ⟪f, f⟫ = 0 := by
  sorry

theorem lp.inner_eq_zero_iff_norm_eq_zero {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f : lp G 2) :
    ⟪f, f⟫ = 0 ↔ ‖f‖ = 0 := by
  sorry

theorem lp.inner_le_mul_norm {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (f g : lp G 2) :
    ‖⟪f, g⟫‖ ≤ ‖f‖ * ‖g‖ := by
  sorry

theorem lp.inner_eq_zero_of_orthogonal {ι 𝕜 : Type*} [RCLike 𝕜]
    {G : ι → Type*}
    [NormedAddCommGroup (∀ i, G i)]
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    {f g : lp G 2}
    (h : ∀ i, ⟪f i, g i⟫ = 0) :
    ⟪f, g⟫ = 0 := by
  sorry

theorem lp.orthogonal_family_singleton
    {ι 𝕜 : Type*} [DecidableEq ι] [RCLike 𝕜]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (i : ι) :
    Orthogonal 𝕜 (fun x : G i => lp.single 2 i x) := by
  sorry

theorem IsHilbertSum.linearIsometryEquiv_isometry
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : IsHilbertSum 𝕜 G V) :
    Isometry hV.linearIsometryEquiv := by
  sorry

theorem IsHilbertSum.linearIsometryEquiv_symm_isometry
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : IsHilbertSum 𝕜 G V) :
    Isometry hV.linearIsometryEquiv.symm := by
  sorry

theorem HilbertBasis.exists_orthonormal_family
    {ι κ 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E] :
    ∃ (b : HilbertBasis κ 𝕜 E), True := by
  sorry

theorem HilbertBasis.finite_spans_dense'
    {ι 𝕜 : Type*} [DecidableEq E] [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) :
    Dense (⋃ (J : Finset ι), span 𝕜 (J.image (b : ι → E))) := by
  sorry

theorem HilbertBasis.comp_continuousLinearMap
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F]
    (b : HilbertBasis ι 𝕜 E) (T : E →L[𝕜] F) :
    True := by
  sorry

theorem HilbertBasis.hasSum_image
    {ι κ 𝕜 : Type*} [RCLike 𝕜]
    {E F : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [CompleteSpace F]
    (b : HilbertBasis ι 𝕜 E) (T : E →L[𝕜] F) (x : E) :
    HasSum (fun i => b.repr x i • T (b i)) (T x) := by
  sorry

theorem HilbertBasis.hasSum_repr_normSq
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x : E) :
    HasSum (fun i => ‖b.repr x i‖ ^ 2) ‖x‖ ^ 2 := by
  sorry

theorem HilbertBasis.repr_eq_iff
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) :
    b.repr x = b.repr y ↔ x = y := by
  sorry

theorem HilbertBasis.repr_symm_eq_iff
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    (b : HilbertBasis ι 𝕜 E) (f g : ℓ²(ι, 𝕜)) :
    b.repr.symm f = b.repr.symm g ↔ f = g := by
  sorry

theorem HilbertBasis.repr_isometry_iff
    {ι 𝕜 : Type*} [RCLike 𝕜]
    (E : Type*) [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
    (b : HilbertBasis ι 𝕜 E) (x y : E) :
    ‖b.repr x - b.repr y‖ = ‖x - y‖ := by
  sorry

theorem HilbertBasis.repr_measurable
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [MeasurableSpace E]
    [BorelSpace E]
    (b : HilbertBasis ι 𝕜 E) :
    Measurable b.repr := by
  sorry

theorem HilbertBasis.repr_symm_measurable
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [MeasurableSpace E]
    [BorelSpace E]
    (b : HilbertBasis ι 𝕜 E) :
    Measurable b.repr.symm := by
  sorry

theorem OrthogonalFamily.linearIsometry_surjective_iff
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E)
    (hV : OrthogonalFamily 𝕜 G V) :
    Function.Surjective hV.linearIsometry ↔
      ⊤ ≤ (⨆ i, LinearMap.range (V i).toLinearMap).topologicalClosure := by
  sorry

theorem IsHilbertSum_iff_orthogonalFamily_and_dense
    {ι 𝕜 : Type*} [RCLike 𝕜]
    {E : Type*}
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [CompleteSpace E]
    {G : ι → Type*}
    [∀ i, NormedAddCommGroup (G i)] [∀ i, InnerProductSpace 𝕜 (G i)]
    (V : ∀ i, G i →ₗᵢ[𝕜] E) :
    IsHilbertSum 𝕜 G V ↔
      OrthogonalFamily 𝕜 G V ∧
        ⊤ ≤ (⨆ i, LinearMap.range (V i).toLinearMap).topologicalClosure := by
  sorry
