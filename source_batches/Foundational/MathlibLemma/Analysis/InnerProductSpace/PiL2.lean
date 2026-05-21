import Mathlib

lemma EuclideanSpace.inner_single_left_real {ι : Type*} [Fintype ι]
    (i : ι) (a : ℝ) (v : EuclideanSpace ℝ ι) :
    ⟪EuclideanSpace.single i a, v⟫_ℝ = a * v i := by
  sorry

lemma EuclideanSpace.inner_single_right_real {ι : Type*} [Fintype ι]
    (i : ι) (a : ℝ) (v : EuclideanSpace ℝ ι) :
    ⟪v, EuclideanSpace.single i a⟫_ℝ = v i * a := by
  sorry

lemma EuclideanSpace.inner_single_single {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i j : ι) (a b : 𝕜) :
    ⟪EuclideanSpace.single i a, EuclideanSpace.single j b⟫ =
      if i = j then conj a * b else 0 := by
  sorry

lemma EuclideanSpace.inner_single_single_real {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i j : ι) (a b : ℝ) :
    ⟪EuclideanSpace.single i a, EuclideanSpace.single j b⟫_ℝ =
      if i = j then a * b else 0 := by
  sorry

lemma EuclideanSpace.single_inner_eq {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) (a : 𝕜) (v : EuclideanSpace 𝕜 ι) :
    ⟪EuclideanSpace.single i a, v⟫ = conj a * v i := by
  sorry

lemma EuclideanSpace.inner_single_eq {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) (a : 𝕜) (v : EuclideanSpace 𝕜 ι) :
    ⟪v, EuclideanSpace.single i a⟫ = a * conj (v i) := by
  sorry

lemma EuclideanSpace.single_orthonormal (ι : Type*) [Fintype ι] [DecidableEq ι] :
    Orthonormal 𝕜 (fun i : ι => EuclideanSpace.single i (1 : 𝕜)) := by
  sorry

lemma EuclideanSpace.single_ne_zero_iff {ι : Type*} [DecidableEq ι]
    {i : ι} {a : 𝕜} :
    EuclideanSpace.single i a ≠ 0 ↔ a ≠ 0 := by
  sorry

lemma EuclideanSpace.norm_single_eq_abs {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) (a : 𝕜) :
    ‖EuclideanSpace.single i a‖ = ‖a‖ := by
  sorry

lemma EuclideanSpace.single_eq_iff {ι : Type*} [DecidableEq ι]
    {i j : ι} {a b : 𝕜} :
    EuclideanSpace.single i a = EuclideanSpace.single j b ↔
      (i = j ∧ a = b) ∨ (a = 0 ∧ b = 0) := by
  sorry

lemma EuclideanSpace.norm_eq_zero_iff {𝕜 : Type*} [RCLike 𝕜]
    {n : Type*} [Fintype n] (x : EuclideanSpace 𝕜 n) :
    ‖x‖ = 0 ↔ x = 0 := by
  sorry

lemma EuclideanSpace.inner_eq_sum_mul_conj {ι : Type*} [Fintype ι]
    (x y : EuclideanSpace 𝕜 ι) :
    ⟪x, y⟫ = ∑ i, x i * conj (y i) := by
  sorry

lemma EuclideanSpace.inner_eq_sum_conj_mul {ι : Type*} [Fintype ι]
    (x y : EuclideanSpace 𝕜 ι) :
    ⟪x, y⟫ = ∑ i, conj (x i) * y i := by
  sorry

lemma EuclideanSpace.inner_real_eq_sum_mul {ι : Type*} [Fintype ι]
    (x y : EuclideanSpace ℝ ι) :
    ⟪x, y⟫_ℝ = ∑ i, x i * y i := by
  sorry

lemma EuclideanSpace.inner_standardBasis_left {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) (x : EuclideanSpace 𝕜 ι) :
    ⟪EuclideanSpace.basisFun ι 𝕜 i, x⟫ = x i := by
  sorry

lemma EuclideanSpace.inner_standardBasis_right {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) (x : EuclideanSpace 𝕜 ι) :
    ⟪x, EuclideanSpace.basisFun ι 𝕜 i⟫ = conj (x i) := by
  sorry

lemma EuclideanSpace.norm_eq_sum_inner_single {ι : Type*} [Fintype ι] [DecidableEq ι]
    (x : EuclideanSpace 𝕜 ι) :
    ‖x‖ ^ 2 = ∑ i, ‖⟪EuclideanSpace.single i (1 : 𝕜), x⟫‖ ^ 2 := by
  sorry

lemma EuclideanSpace.eq_of_inner_single_eq {ι : Type*} [Fintype ι] [DecidableEq ι]
    {x y : EuclideanSpace 𝕜 ι}
    (h : ∀ i, ⟪EuclideanSpace.single i (1 : 𝕜), x⟫ = ⟪EuclideanSpace.single i (1 : 𝕜), y⟫) :
    x = y := by
  sorry

lemma EuclideanSpace.norm_le_of_forall_inner_le {ι : Type*} [Fintype ι]
    {x y : EuclideanSpace 𝕜 ι}
    (h : ∀ z, ‖⟪x, z⟫‖ ≤ ‖⟪y, z⟫‖) :
    ‖x‖ ≤ ‖y‖ := by
  sorry

lemma EuclideanSpace.isometry_matrix_mul_left {m n : Type*}
    [Fintype m] [Fintype n] (A : Matrix m n 𝕜)
    (hA : Aᴴ ⬝ A = 1) :
    ∀ x y : EuclideanSpace 𝕜 n,
      dist (Matrix.toEuclideanLin A x) (Matrix.toEuclideanLin A y) = dist x y := by
  sorry

lemma EuclideanSpace.isometry_matrix_mul_right {m n : Type*}
    [Fintype m] [Fintype n] (A : Matrix m n 𝕜)
    (hA : A ⬝ Aᴴ = 1) :
    ∀ x y : EuclideanSpace 𝕜 n,
      dist (Matrix.toEuclideanLin A x) (Matrix.toEuclideanLin A y) = dist x y := by
  sorry

lemma OrthonormalBasis.repr_isometry (b : OrthonormalBasis ι 𝕜 E) :
    Isometry b.repr := by
  sorry

lemma OrthonormalBasis.repr_symm_isometry (b : OrthonormalBasis ι 𝕜 E) :
    Isometry b.repr.symm := by
  sorry

lemma OrthonormalBasis.norm_repr (b : OrthonormalBasis ι 𝕜 E) (x : E) :
    ‖b.repr x‖ = ‖x‖ := by
  sorry

lemma OrthonormalBasis.norm_repr_symm (b : OrthonormalBasis ι 𝕜 E) (x : EuclideanSpace 𝕜 ι) :
    ‖b.repr.symm x‖ = ‖x‖ := by
  sorry

lemma OrthonormalBasis.repr_mul (b : OrthonormalBasis ι 𝕜 E) (c : 𝕜) (x : E) :
    b.repr (c • x) = c • b.repr x := by
  sorry

lemma OrthonormalBasis.repr_add (b : OrthonormalBasis ι 𝕜 E) (x y : E) :
    b.repr (x + y) = b.repr x + b.repr y := by
  sorry

lemma OrthonormalBasis.repr_sub (b : OrthonormalBasis ι 𝕜 E) (x y : E) :
    b.repr (x - y) = b.repr x - b.repr y := by
  sorry

lemma OrthonormalBasis.repr_zero (b : OrthonormalBasis ι 𝕜 E) :
    b.repr 0 = 0 := by
  sorry

lemma OrthonormalBasis.repr_neg (b : OrthonormalBasis ι 𝕜 E) (x : E) :
    b.repr (-x) = - b.repr x := by
  sorry

lemma OrthonormalBasis.repr_eq_iff {b : OrthonormalBasis ι 𝕜 E} {x y : E} :
    b.repr x = b.repr y ↔ x = y := by
  sorry

lemma OrthonormalBasis.repr_inj (b : OrthonormalBasis ι 𝕜 E) :
    Function.Injective b.repr := by
  sorry

lemma OrthonormalBasis.repr_symm_inj (b : OrthonormalBasis ι 𝕜 E) :
    Function.Injective b.repr.symm := by
  sorry

lemma OrthonormalBasis.repr_inner_eq (b : OrthonormalBasis ι 𝕜 E) (x y : E) :
    ⟪b.repr x, b.repr y⟫ = ⟪x, y⟫ := by
  sorry

lemma OrthonormalBasis.repr_symm_inner_eq (b : OrthonormalBasis ι 𝕜 E)
    (x y : EuclideanSpace 𝕜 ι) :
    ⟪b.repr.symm x, b.repr.symm y⟫ = ⟪x, y⟫ := by
  sorry

lemma OrthonormalBasis.repr_orthogonalProjection (b : OrthonormalBasis ι 𝕜 E)
    (U : Submodule 𝕜 E) [CompleteSpace U] (x : E) :
    b.repr (U.orthogonalProjection x) =
      PiLp.map 2 (fun i => (U.subtypeL).orthogonalProjection) (b.repr x) := by
  sorry

lemma OrthonormalBasis.repr_span_eq {b : OrthonormalBasis ι 𝕜 E}
    (s : Set ι) (x : E)
    (hx : x ∈ Submodule.span 𝕜 (b '' s)) :
    ∀ i ∉ s, b.repr x i = 0 := by
  sorry

lemma OrthonormalBasis.mem_span_iff_repr_support {b : OrthonormalBasis ι 𝕜 E}
    (s : Set ι) (x : E) :
    x ∈ Submodule.span 𝕜 (b '' s) ↔
      ∀ i, b.repr x i ≠ 0 → i ∈ s := by
  sorry

lemma OrthonormalBasis.repr_finite_support (b : OrthonormalBasis ι 𝕜 E) (x : E) :
    {i | b.repr x i ≠ 0}.Finite := by
  sorry

lemma OrthonormalBasis.repr_eq_single_sum (b : OrthonormalBasis ι 𝕜 E) (x : E) :
    b.repr x = PiLp.toLp 2 (fun i => ⟪b i, x⟫) := by
  sorry

lemma OrthonormalBasis.sum_repr_norm_sq (b : OrthonormalBasis ι 𝕜 E) (x : E) :
    ∑ i, ‖b.repr x i‖ ^ 2 = ‖x‖ ^ 2 := by
  sorry

lemma OrthonormalBasis.repr_orthogonal (b : OrthonormalBasis ι 𝕜 E)
    {x : E} (i : ι)
    (h : x ∈ (𝕜 ∙ b i)ᗮ) :
    b.repr x i = 0 := by
  sorry

lemma OrthonormalBasis.repr_single (b : OrthonormalBasis ι 𝕜 E) (i : ι) (a : 𝕜) :
    b.repr (a • b i) = EuclideanSpace.single i a := by
  sorry

lemma OrthonormalBasis.repr_symm_single (b : OrthonormalBasis ι 𝕜 E)
    (i : ι) (a : 𝕜) :
    b.repr.symm (EuclideanSpace.single i a) = a • b i := by
  sorry

lemma OrthonormalBasis.map_equiv_repr (b : OrthonormalBasis ι 𝕜 E)
    (L : E ≃ₗᵢ[𝕜] E) :
    (b.map L).repr = b.repr.trans L.toLinearIsometry.symm := by
  sorry

lemma OrthonormalBasis.comp_equiv (b : OrthonormalBasis ι 𝕜 E)
    (L : E ≃ₗᵢ[𝕜] E) :
    OrthonormalBasis.equiv b (b.map L) (Equiv.refl ι) = L := by
  sorry

lemma OrthonormalBasis.inner_finset_sum_left (b : OrthonormalBasis ι 𝕜 E)
    (s : Finset ι) (a : ι → 𝕜) (x : E) :
    ⟪∑ i in s, a i • b i, x⟫ =
      ∑ i in s, a i * ⟪b i, x⟫ := by
  sorry

lemma OrthonormalBasis.inner_finset_sum_right (b : OrthonormalBasis ι 𝕜 E)
    (s : Finset ι) (a : ι → 𝕜) (x : E) :
    ⟪x, ∑ i in s, a i • b i⟫ =
      ∑ i in s, conj (a i) * ⟪x, b i⟫ := by
  sorry

lemma OrthonormalBasis.repr_sum (b : OrthonormalBasis ι 𝕜 E)
    (s : Finset ι) (a : ι → 𝕜) :
    b.repr (∑ i in s, a i • b i) =
      PiLp.toLp 2 (fun j => ∑ i in s, a i * (if j = i then 1 else 0 : 𝕜)) := by
  sorry

lemma OrthonormalBasis.sum_repr_eq_orthogonalProjection
    (b : OrthonormalBasis ι 𝕜 E) (U : Submodule 𝕜 E)
    [CompleteSpace U] (x : E)
    (hU : SetLike.range b ⊆ U) :
    ∑ i, ⟪b i, x⟫ • b i = U.orthogonalProjection x := by
  sorry

lemma OrthonormalBasis.isometryEquiv (b : OrthonormalBasis ι 𝕜 E) :
    Isometry (b.equiv (EuclideanSpace.basisFun ι 𝕜) (Equiv.refl ι)) := by
  sorry

lemma OrthonormalBasis.equiv_isUnit_det (b b' : OrthonormalBasis ι 𝕜 E) :
    IsUnit (Matrix.det (b.toBasis.toMatrix b'.toBasis)) := by
  sorry

lemma OrthonormalBasis.equiv_det_abs_eq_one_real
    (b b' : OrthonormalBasis ι ℝ F) :
    ‖Matrix.det (b.toBasis.toMatrix b'.toBasis)‖ = 1 := by
  sorry

lemma OrthonormalBasis.equiv_det_eq_one_or_neg_one_real
    (b b' : OrthonormalBasis ι ℝ F) :
    Matrix.det (b.toBasis.toMatrix b'.toBasis) = 1 ∨
      Matrix.det (b.toBasis.toMatrix b'.toBasis) = -1 := by
  sorry

lemma OrthonormalBasis.stdOrthonormalBasis_isometry (𝕜 E)
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E] :
    Isometry (stdOrthonormalBasis 𝕜 E).repr := by
  sorry

lemma OrthonormalBasis.stdOrthonormalBasis_repr_symm (𝕜 E)
    [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E] :
    (stdOrthonormalBasis 𝕜 E).repr.symm =
      (stdOrthonormalBasis 𝕜 E).repr.symm := by
  sorry

lemma Orthonormal.exists_orthonormalBasis_extension_subtype
    {s : Set E} (hv : Orthonormal 𝕜 ((↑) : s → E)) :
    ∃ (t : Finset E) (b : OrthonormalBasis t 𝕜 E),
      s ⊆ t ∧ (∀ x ∈ s, b ⟨x, by intro hx; exact ?_⟩ = x) := by
  sorry

lemma Orthonormal.exists_orthonormalBasis_extension_index
    {ι : Type*} [Fintype ι] {v : ι → E} (hv : Orthonormal 𝕜 v) :
    ∃ b : OrthonormalBasis ι 𝕜 E, ⇑b = v := by
  sorry

lemma OrthonormalBasis.reindex_std
    (b : OrthonormalBasis ι 𝕜 E) [Fintype ι] :
    ∃ e : ι ≃ Fin (finrank 𝕜 E),
      (b.reindex e) = stdOrthonormalBasis 𝕜 E := by
  sorry

lemma OrthonormalBasis.subordinateOrthonormalBasis_orthonormal
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    {V : ι → Submodule 𝕜 E} (hV : IsInternal V) (hn : finrank 𝕜 E = _)
    (hV' : OrthogonalFamily 𝕜 (fun i => V i) fun i => (V i).subtypeₗᵢ) :
    Orthonormal 𝕜 (hV.subordinateOrthonormalBasis hn hV') := by
  sorry

lemma OrthonormalBasis.subordinateOrthonormalBasis_span
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    {V : ι → Submodule 𝕜 E} (hV : IsInternal V) (hn : finrank 𝕜 E = _)
    (hV' : OrthogonalFamily 𝕜 (fun i => V i) fun i => (V i).subtypeₗᵢ) :
    Submodule.span 𝕜 (Set.range (hV.subordinateOrthonormalBasis hn hV')) = ⊤ := by
  sorry

lemma Complex.orthonormalBasisOneI_inner_apply (z : ℂ) :
    ⟪Complex.orthonormalBasisOneI 0, z⟫_ℝ = z.re := by
  sorry

lemma Complex.orthonormalBasisOneI_inner_apply_im (z : ℂ) :
    ⟪Complex.orthonormalBasisOneI 1, z⟫_ℝ = z.im := by
  sorry

lemma Complex.isometryOfOrthonormal_isometry (v : OrthonormalBasis (Fin 2) ℝ F) :
    Isometry (Complex.isometryOfOrthonormal v) := by
  sorry

lemma Complex.isometryOfOrthonormal_isometry_symm (v : OrthonormalBasis (Fin 2) ℝ F) :
    Isometry (Complex.isometryOfOrthonormal v).symm := by
  sorry

lemma Complex.isometryOfOrthonormal_inner
    (v : OrthonormalBasis (Fin 2) ℝ F) (z w : ℂ) :
    ⟪Complex.isometryOfOrthonormal v z,
      Complex.isometryOfOrthonormal v w⟫_ℝ = ⟪z, w⟫_ℝ := by
  sorry

lemma Pi.orthonormalBasis_orthonormal
    {η : Type*} [Fintype η] {ι : η → Type*} [∀ i, Fintype (ι i)]
    {E : η → Type*} [∀ i, NormedAddCommGroup (E i)]
    [∀ i, InnerProductSpace 𝕜 (E i)]
    (B : ∀ i, OrthonormalBasis (ι i) 𝕜 (E i)) :
    Orthonormal 𝕜 (Pi.orthonormalBasis B) := by
  sorry

lemma Pi.orthonormalBasis_span_eq
    {η : Type*} [Fintype η] {ι : η → Type*} [∀ i, Fintype (ι i)]
    {E : η → Type*} [∀ i, NormedAddCommGroup (E i)]
    [∀ i, InnerProductSpace 𝕜 (E i)]
    (B : ∀ i, OrthonormalBasis (ι i) 𝕜 (E i)) :
    Submodule.span 𝕜 (Set.range (Pi.orthonormalBasis B)) = ⊤ := by
  sorry

lemma DirectSum.IsInternal.collectedOrthonormalBasis_orthonormal
    {ι : Type*} [DecidableEq ι] {V : ι → Submodule 𝕜 E}
    (hV : IsInternal V)
    (hV' : OrthogonalFamily 𝕜 (fun i => V i) fun i => (V i).subtypeₗᵢ)
    {α : ι → Type*} [∀ i, Fintype (α i)]
    (v_family : ∀ i, OrthonormalBasis (α i) 𝕜 (V i)) :
    Orthonormal 𝕜 (hV.collectedOrthonormalBasis hV' v_family) := by
  sorry

lemma DirectSum.IsInternal.collectedOrthonormalBasis_span
    {ι : Type*} [DecidableEq ι] {V : ι → Submodule 𝕜 E}
    (hV : IsInternal V)
    (hV' : OrthogonalFamily 𝕜 (fun i => V i) fun i => (V i).subtypeₗᵢ)
    {α : ι → Type*} [∀ i, Fintype (α i)]
    (v_family : ∀ i, OrthonormalBasis (α i) 𝕜 (V i)) :
    Submodule.span 𝕜 (Set.range (hV.collectedOrthonormalBasis hV' v_family)) = ⊤ := by
  sorry

lemma OrthonormalBasis.fromOrthogonalSpanSingleton_orthonormal
    (n : ℕ) [Fact (finrank 𝕜 E = n + 1)] {v : E} (hv : v ≠ 0) :
    Orthonormal 𝕜 (OrthonormalBasis.fromOrthogonalSpanSingleton (E := E) n hv) := by
  sorry

lemma OrthonormalBasis.fromOrthogonalSpanSingleton_span
    (n : ℕ) [Fact (finrank 𝕜 E = n + 1)] {v : E} (hv : v ≠ 0) :
    Submodule.span 𝕜
      (Set.range (OrthonormalBasis.fromOrthogonalSpanSingleton (E := E) n hv)) = ⊤ := by
  sorry

lemma LinearIsometry.extend_isometry
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
    [FiniteDimensional 𝕜 V] {S : Submodule 𝕜 V}
    (L : S →ₗᵢ[𝕜] V) :
    Isometry L.extend := by
  sorry

lemma LinearIsometry.extend_restrict
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
    [FiniteDimensional 𝕜 V] {S : Submodule 𝕜 V}
    (L : S →ₗᵢ[𝕜] V) (x : S) :
    L.extend x = L x := by
  sorry

lemma LinearIsometry.extend_unique
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
    [FiniteDimensional 𝕜 V] {S : Submodule 𝕜 V}
    (L : S →ₗᵢ[𝕜] V)
    (M : V →ₗᵢ[𝕜] V)
    (hM : ∀ x : S, M x = L x) :
    M = L.extend := by
  sorry

lemma EuclideanSpace.toEuclideanLin_injective
    {m n : Type*} [Fintype m] [Fintype n] :
    Function.Injective (Matrix.toEuclideanLin : Matrix m n 𝕜 → _) := by
  sorry

lemma EuclideanSpace.toEuclideanLin_surjective
    {m n : Type*} [Fintype m] [Fintype n] :
    Function.Surjective (Matrix.toEuclideanLin : Matrix m n 𝕜 → _) := by
  sorry

lemma EuclideanSpace.toEuclideanLin_isometry
    {n : Type*} [Fintype n] :
    Isometry (Matrix.toEuclideanLin : Matrix n n 𝕜 → _) := by
  sorry

lemma EuclideanSpace.ball_zero_eq_inner
    {n : Type*} [Fintype n]
    (r : ℝ) (hr : 0 ≤ r) :
    Metric.ball (0 : EuclideanSpace ℝ n) r =
      {x | ⟪x, x⟫_ℝ < r ^ 2} := by
  sorry

lemma EuclideanSpace.closedBall_zero_eq_inner
    {n : Type*} [Fintype n]
    (r : ℝ) (hr : 0 ≤ r) :
    Metric.closedBall (0 : EuclideanSpace ℝ n) r =
      {x | ⟪x, x⟫_ℝ ≤ r ^ 2} := by
  sorry

lemma EuclideanSpace.sphere_zero_eq_inner
    {n : Type*} [Fintype n]
    (r : ℝ) (hr : 0 ≤ r) :
    Metric.sphere (0 : EuclideanSpace ℝ n) r =
      {x | ⟪x, x⟫_ℝ = r ^ 2} := by
  sorry

lemma EuclideanSpace.orthogonal_singleton
    {n : Type*} [Fintype n]
    (x : EuclideanSpace 𝕜 n) :
    (𝕜 ∙ x)ᗮ = {y | ⟪x, y⟫ = 0} := by
  sorry

lemma EuclideanSpace.orthogonal_standardBasis
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) :
    (𝕜 ∙ EuclideanSpace.single i (1 : 𝕜))ᗮ =
      {x : EuclideanSpace 𝕜 ι | x i = 0} := by
  sorry

lemma OrthonormalBasis.sum_mul_inner (b : OrthonormalBasis ι 𝕜 E)
    (x y : E) :
    ∑ i, ⟪x, b i⟫ * ⟪b i, y⟫ = ⟪x, y⟫ := by
  sorry

lemma OrthonormalBasis.coeff_eq_inner (b : OrthonormalBasis ι 𝕜 E)
    (x : E) (i : ι) :
    b.repr x i = ⟪b i, x⟫ := by
  sorry
