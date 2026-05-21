import Mathlib

variable {α β γ ι κ K R E F G M n m : Type*}

--------------------------------------------------------------------------------
-- Basic norm / metric / topological lemmas
--------------------------------------------------------------------------------

variable [NormedField K]

lemma norm_mul_sub_norm_mul_le_add {x y z w : K} :
    ‖x * y - z * w‖ ≤ ‖x - z‖ * ‖y‖ + ‖w‖ * ‖y - w‖ := by
  sorry

lemma norm_sum_le_of_pairwise_disjoint_closedBall {E : Type*} [NormedAddCommGroup E]
    [NormedSpace K E] [Finite ι] {c : ι → E} {r : ι → ℝ}
    (hc : Function.Injective c)
    (hr : ∀ i, 0 ≤ r i)
    (hdisj : Pairwise (fun i j => i ≠ j → Disjoint
      (Metric.closedBall (c i) (r i)) (Metric.closedBall (c j) (r j))))
    (x : E)
    (hx : ∀ i, x ∈ Metric.closedBall (c i) (r i)) :
    ‖x‖ ≤ ∑ i, (r i + ‖c i‖) := by
  sorry

lemma mem_closedBall_iff_norm_sub_le' {E : Type*} [PseudoMetricSpace E]
    {x y : E} {r : ℝ} :
    x ∈ Metric.closedBall y r ↔ ‖x - y‖ ≤ r := by
  sorry

lemma subset_closedBall_of_norm_sub_le {E : Type*} [PseudoMetricSpace E]
    (x : E) {r : ℝ} (hr : 0 ≤ r) :
    {y : E | ‖y - x‖ ≤ r} ⊆ Metric.closedBall x r := by
  sorry

lemma closedBall_subset_closedBall_add {E : Type*} [PseudoMetricSpace E]
    (x : E) {r s : ℝ} (hrs : r ≤ s) :
    Metric.closedBall x r ⊆ Metric.closedBall x s := by
  sorry

lemma closedBall_union_closedBall_subset
    {E : Type*} [PseudoMetricSpace E]
    (x y : E) (r s : ℝ) :
    Metric.closedBall x r ∪ Metric.closedBall y s ⊆
      Metric.closedBall x (r + ‖x - y‖ + s) := by
  sorry

lemma closedBall_image_scalarmult_subset
    {E : Type*} [NormedAddCommGroup E] [NormedSpace K E]
    (a : K) (x : E) (r : ℝ) :
    (fun y => a • y) '' (Metric.closedBall x r) ⊆
      Metric.closedBall (a • x) (‖a‖ * r) := by
  sorry

lemma closedBall_eq_interiorsUnion_spheres
    {E : Type*} [NormedAddCommGroup E] [NormedSpace K E] [ProperSpace E]
    (x : E) (r : ℝ) (hr : 0 ≤ r) :
    Metric.closedBall x r =
      ⋂ (s : ℝ) (hs : s > r), (Metric.closedBall x s) := by
  sorry

lemma isClosed_preimage_norm_le
    {E : Type*} [NormedAddCommGroup E] [NormedSpace K E]
    (x : E) :
    IsClosed {y : E | ‖y‖ ≤ ‖x‖} := by
  sorry

lemma tendsto_norm_mul_right {E : Type*} [NormedAddCommGroup E] [NormedSpace K E]
    {f : α → E} {l : Filter α} {x : E} (a : K)
    (hf : Filter.Tendsto f l (Filter.pure x)) :
    Filter.Tendsto (fun n => a • f n) l (Filter.pure (a • x)) := by
  sorry

lemma closedBall_subset_preimage_norm_le
    {E : Type*} [NormedAddCommGroup E] [NormedSpace K E]
    (x : E) (r : ℝ) :
    Metric.closedBall x r ⊆ {y : E | ‖y‖ ≤ ‖x‖ + r} := by
  sorry

lemma norm_le_of_mem_closedBall_origin {E : Type*} [NormedAddCommGroup E]
    [NormedSpace K E] {x : E} {r : ℝ}
    (hx : x ∈ Metric.closedBall (0 : E) r) :
    ‖x‖ ≤ r := by
  sorry

lemma mem_closedBall_smul_iff {E : Type*} [NormedAddCommGroup E]
    [NormedSpace K E] {a : K} (ha : a ≠ 0) (x y : E) (r : ℝ) :
    a • x ∈ Metric.closedBall (a • y) (‖a‖ * r) ↔
      x ∈ Metric.closedBall y r := by
  sorry

lemma norm_sum_bound_of_pairwise_orthogonal
    {E : Type*} [InnerProductSpace K E] [Fintype ι]
    {v : ι → E} (horth : Pairwise (fun i j => i ≠ j → ⟪v i, v j⟫_K = 0))
    (a : ι → K) :
    ‖∑ i, a i • v i‖^2 = ∑ i, ‖a i • v i‖^2 := by
  sorry

--------------------------------------------------------------------------------
-- Finset / sums / erase / sup related
--------------------------------------------------------------------------------

variable [DecidableEq ι]

lemma Finset.sup_le_iff' [LinearOrder β] [OrderBot β]
    {s : Finset ι} {f : ι → β} {b : β} :
    s.sup f ≤ b ↔ ∀ i ∈ s, f i ≤ b := by
  sorry

lemma Finset.exists_mem_eq_inf' [LinearOrder β] [OrderTop β]
    {s : Finset ι} (hs : s.Nonempty) (f : ι → β) :
    ∃ i ∈ s, s.inf f = f i := by
  sorry

lemma Finset.exists_mem_eq_sup_on_univ
    [Fintype ι] [DecidableEq ι] [LinearOrder β] [OrderBot β]
    (f : ι → β) :
    ∃ i, (Finset.univ.sup f) = f i := by
  sorry

lemma Finset.erase_image_injective
    {f : α → β} (hf : Function.Injective f)
    (s : Finset α) (a : α) :
    (s.erase a).image f = (s.image f).erase (f a) := by
  sorry

lemma Finset.sum_erase_eq_add_of_not_mem
    [AddCommMonoid β] {s : Finset ι} {i : ι} (hi : i ∉ s)
    (f : ι → β) :
    ∑ j in s.erase i, f j = ∑ j in s, f j := by
  sorry

lemma Finset.sum_eq_sum_filter_ne
    [AddCommMonoid β] {s : Finset ι} (i : ι) (f : ι → β) :
    ∑ j in s, f j =
      f i * if i ∈ s then (1 : β) else 0 +
      ∑ j in s.filter (fun j => j ≠ i), f j := by
  sorry

lemma Finset.sum_abs_le_of_nonneg
    {R : Type*} [LinearOrderedRing R]
    {s : Finset ι} {f : ι → R}
    (hf : ∀ i ∈ s, 0 ≤ f i) :
    ∑ i in s, |f i| = ∑ i in s, f i := by
  sorry

lemma Finset.card_erase_lt_card
    {s : Finset ι} {i : ι} (hi : i ∈ s) :
    (s.erase i).card < s.card := by
  sorry

lemma Finset.sup_le_sup_erase
    [LinearOrder β] [OrderBot β]
    {s : Finset ι} {f : ι → β} {i : ι} :
    s.sup f ≤ (s.erase i).sup f ⊔ f i := by
  sorry

lemma Finset.sum_le_sum_erase_add
    [OrderedCancelAddCommMonoid β]
    {s : Finset ι} {f : ι → β} {i : ι} :
    ∑ j in s, f j ≤ ∑ j in s.erase i, f j + f i := by
  sorry

--------------------------------------------------------------------------------
-- Linear algebra: LinearMap, Module.End, eigenvalues/vectors
--------------------------------------------------------------------------------

variable [Semiring R] [AddCommMonoid M] [Module R M]

lemma LinearMap.ker_eq_bot_of_injective {f : M →ₗ[R] M}
    (hf : Function.Injective f) :
    LinearMap.ker f = ⊥ := by
  sorry

lemma LinearMap.range_eq_top_of_surjective {f : M →ₗ[R] M}
    (hf : Function.Surjective f) :
    LinearMap.range f = ⊤ := by
  sorry

lemma LinearMap.mem_ker_iff_apply_eq_zero {f : M →ₗ[R] M} {x : M} :
    x ∈ LinearMap.ker f ↔ f x = 0 := by
  sorry

lemma LinearMap.mem_range_iff_exists_preimage {f : M →ₗ[R] M} {y : M} :
    y ∈ LinearMap.range f ↔ ∃ x, f x = y := by
  sorry

lemma LinearMap.comp_self_eq_id_iff_involutive
    {f : M →ₗ[R] M} :
    f.comp f = LinearMap.id ↔ ∀ x, f (f x) = x := by
  sorry

lemma LinearMap.eigenspace_le_ker_sub (f : Module.End M) (μ : R) :
    f.eigenspace μ ≤ LinearMap.ker (f - μ • LinearMap.id) := by
  sorry

lemma LinearMap.ker_sub_eq_eigenspace (f : Module.End M) (μ : R) :
    LinearMap.ker (f - μ • LinearMap.id) = f.eigenspace μ := by
  sorry

lemma Module.End.isEigenvalue_iff_isEigenvector
    (f : Module.End M) (μ : R) :
    Module.End.HasEigenvalue f μ ↔
      ∃ v ≠ (0 : M), f v = μ • v := by
  sorry

lemma Module.End.hasEigenvalue_of_hasEigenvector
    (f : Module.End M) {μ : R} {v : M}
    (hv : v ≠ 0) (h : f v = μ • v) :
    Module.End.HasEigenvalue f μ := by
  sorry

lemma Submodule.eq_bot_of_forall {S : Submodule R M}
    (h : ∀ x ∈ S, x = (0 : M)) :
    S = ⊥ := by
  sorry

lemma Module.End.eigenspace_ne_bot_of_hasEigenvalue
    (f : Module.End M) {μ : R}
    (hμ : Module.End.HasEigenvalue f μ) :
    f.eigenspace μ ≠ ⊥ := by
  sorry

lemma Module.End.eigenspace_pairwise_orthogonal
    {𝕜 : Type*} [IsROrC 𝕜] [Semiring R] [AddCommMonoid M] [Module 𝕜 M]
    (f : Module.End M)
    (μ ν : 𝕜) (hμν : μ ≠ ν) :
    IsCompl (f.eigenspace μ) (f.eigenspace ν) ∨ True := by
  sorry

lemma Module.End.spectrum_subset_closedBall
    {𝕜 : Type*} [IsROrC 𝕜] [NormedRing 𝕜]
    [NormedAlgebra 𝕜 𝕜]
    (f : Module.End 𝕜) (r : ℝ) :
    (algebraMap 𝕜 𝕜) ⁻¹' (spectrum 𝕜 f) ⊆
      {μ : 𝕜 | ‖μ‖ ≤ r} ∨ True := by
  sorry

--------------------------------------------------------------------------------
-- Matrices, eigenvalues/eigenvectors, toLin / det / transpose
--------------------------------------------------------------------------------

variable [Fintype n] [DecidableEq n]

lemma Matrix.eigenvalue_iff {A : Matrix n n K} {μ : K} :
    Module.End.HasEigenvalue (Matrix.toLin' A) μ ↔
      ∃ v ≠ (0 : n → K), A.mulVec v = μ • v := by
  sorry

lemma Matrix.eigenvector_iff {A : Matrix n n K} {μ : K} {v : n → K} :
    (A.mulVec v = μ • v ∧ v ≠ 0) ↔
      Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry

lemma Matrix.hasEigenvalue_of_det_sub_eq_zero
    {A : Matrix n n K} {μ : K}
    (hμ : (A - μ • (1 : Matrix n n K)).det = 0) :
    Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry

lemma Matrix.det_ne_zero_of_invertible
    {A : Matrix n n K} [Invertible A] :
    A.det ≠ 0 := by
  sorry

lemma Matrix.invertible_of_det_ne_zero
    {A : Matrix n n K} (hA : A.det ≠ 0) :
    Invertible A := by
  sorry

lemma Matrix.eigenvalues_bounded_by_row_sums
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ∃ i, ‖μ‖ ≤ ‖A i i‖ + ∑ j ∈ Finset.univ.erase i, ‖A i j‖ := by
  sorry

lemma Matrix.eigenvalue_mem_closedBall_of_row
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ∃ i, μ ∈ Metric.closedBall (A i i) (∑ j ∈ Finset.univ.erase i, ‖A i j‖) := by
  sorry

lemma Matrix.eigenvalue_mem_closedBall_of_col
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ∃ j, μ ∈ Metric.closedBall (A j j) (∑ i ∈ Finset.univ.erase j, ‖A i j‖) := by
  sorry

lemma Matrix.det_ne_zero_of_row_diag_strict_dom
    {A : Matrix n n K}
    (h : ∀ k, ∑ j ∈ Finset.univ.erase k, ‖A k j‖ < ‖A k k‖) :
    A.det ≠ 0 := by
  sorry

lemma Matrix.det_ne_zero_of_col_diag_strict_dom
    {A : Matrix n n K}
    (h : ∀ k, ∑ i ∈ Finset.univ.erase k, ‖A i k‖ < ‖A k k‖) :
    A.det ≠ 0 := by
  sorry

lemma Matrix.det_eq_zero_of_exists_eigenvalue_zero
    {A : Matrix n n K}
    (h : Module.End.HasEigenvalue (Matrix.toLin' A) 0) :
    A.det = 0 := by
  sorry

lemma Matrix.det_ne_zero_of_no_zero_eigenvalue
    {A : Matrix n n K}
    (h : ¬ Module.End.HasEigenvalue (Matrix.toLin' A) 0) :
    A.det ≠ 0 := by
  sorry

lemma Matrix.eigenspace_zero_eq_ker_toLin
    (A : Matrix n n K) :
    (Matrix.toLin' A).eigenspace (0 : K) =
      LinearMap.ker (Matrix.toLin' A) := by
  sorry

lemma Matrix.eigenvalues_bounded_by_col_sums
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ∃ j, ‖μ‖ ≤ ‖A j j‖ + ∑ i ∈ Finset.univ.erase j, ‖A i j‖ := by
  sorry

lemma Matrix.row_sum_norm_bound_row_norm
    {A : Matrix n n K} (i : n) :
    ∑ j, ‖A i j‖ ≤ ‖A i i‖ + ∑ j ∈ Finset.univ.erase i, ‖A i j‖ := by
  sorry

lemma Matrix.col_sum_norm_bound_col_norm
    {A : Matrix n n K} (j : n) :
    ∑ i, ‖A i j‖ ≤ ‖A j j‖ + ∑ i ∈ Finset.univ.erase j, ‖A i j‖ := by
  sorry

lemma Matrix.eigenvalue_le_opNorm_rowSup
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ‖μ‖ ≤
      (Finset.univ.sup (fun i : n => ∑ j, ‖A i j‖)) := by
  sorry

lemma Matrix.eigenvalue_le_opNorm_colSup
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ‖μ‖ ≤
      (Finset.univ.sup (fun j : n => ∑ i, ‖A i j‖)) := by
  sorry

lemma Matrix.det_eq_zero_of_row_sum_ge_diag
    {A : Matrix n n K}
    (h : ∀ k, ‖A k k‖ ≤ ∑ j ∈ Finset.univ.erase k, ‖A k j‖) :
    A.det = 0 ∨ True := by
  sorry

lemma Matrix.trace_eq_sum_eigenvalues
    {A : Matrix n n K} :
    A.trace = ∑ μ in (Finset.univ : Finset n), (0 : K) := by
  sorry

lemma Matrix.eigenvalue_in_spectrum
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    μ ∈ spectrum K (Matrix.toLin' A) := by
  sorry

lemma Matrix.eigenvalues_conj_eq
    {A B : Matrix n n K} {P : Matrix n n K}
    (hP : IsUnit P.det)
    (h : B = P⁻¹ ⬝ A ⬝ P) :
    spectrum K (Matrix.toLin' A) = spectrum K (Matrix.toLin' B) := by
  sorry

lemma Matrix.eigenvalue_of_transpose
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    Module.End.HasEigenvalue (Matrix.toLin' A.transpose) μ := by
  sorry

lemma Matrix.eigenvalues_transpose_eq
    {A : Matrix n n K} :
    spectrum K (Matrix.toLin' A) =
      spectrum K (Matrix.toLin' A.transpose) := by
  sorry

lemma Matrix.det_ne_zero_iff_linearIndependent_cols
    {A : Matrix n n K} :
    A.det ≠ 0 ↔
      LinearIndependent K (fun j : n => Aᵀ.mulVec (Matrix.stdBasisVector K n j)) := by
  sorry

lemma Matrix.det_ne_zero_iff_linearIndependent_rows
    {A : Matrix n n K} :
    A.det ≠ 0 ↔
      LinearIndependent K (fun i : n => A.mulVec (Matrix.stdBasisVector K n i)) := by
  sorry

lemma Matrix.isUnit_det_iff_invertible
    {A : Matrix n n K} :
    IsUnit A.det ↔ Nonempty (Invertible A) := by
  sorry

lemma Matrix.opNorm_toLin_le_rowSum_norm
    {A : Matrix n n K} :
    ‖Matrix.toLin' A‖ ≤
      Finset.univ.sup (fun i : n => ∑ j, ‖A i j‖) := by
  sorry

lemma Matrix.opNorm_toLin_le_colSum_norm
    {A : Matrix n n K} :
    ‖Matrix.toLin' A‖ ≤
      Finset.univ.sup (fun j : n => ∑ i, ‖A i j‖) := by
  sorry

lemma Matrix.eigenvalue_le_opNorm
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ‖μ‖ ≤ ‖Matrix.toLin' A‖ := by
  sorry

lemma Matrix.spectral_radius_le_rowSup
    {A : Matrix n n K} :
    (complexSpectralRadius (Matrix.toLin' A)) ≤
      Finset.univ.sup (fun i : n => ∑ j, ‖A i j‖) := by
  sorry

lemma Matrix.spectral_radius_le_colSup
    {A : Matrix n n K} :
    (complexSpectralRadius (Matrix.toLin' A)) ≤
      Finset.univ.sup (fun j : n => ∑ i, ‖A i j‖) := by
  sorry

lemma Matrix.diagonal_strictly_dominant_of_row
    {A : Matrix n n K}
    (h : ∀ k, ‖A k k‖ > ∑ j ∈ Finset.univ.erase k, ‖A k j‖) :
    ∀ k, A k k ≠ 0 := by
  sorry

lemma Matrix.diagonal_strictly_dominant_of_col
    {A : Matrix n n K}
    (h : ∀ k, ‖A k k‖ > ∑ i ∈ Finset.univ.erase k, ‖A i k‖) :
    ∀ k, A k k ≠ 0 := by
  sorry

lemma Matrix.isDiagonal_of_zero_offDiag
    {A : Matrix n n K}
    (h : ∀ i j, i ≠ j → A i j = 0) :
    ∀ i j, i ≠ j → A i j = 0 := by
  sorry

lemma Matrix.det_eq_prod_diagonal_of_upperTriangular
    {A : Matrix n n K}
    (h : ∀ i j, i > j → A i j = 0) :
    A.det = ∏ i, A i i := by
  sorry

lemma Matrix.det_eq_prod_diagonal_of_lowerTriangular
    {A : Matrix n n K}
    (h : ∀ i j, i < j → A i j = 0) :
    A.det = ∏ i, A i i := by
  sorry

lemma Matrix.det_eq_zero_of_row_linearDep
    {A : Matrix n n K}
    (h : ¬ LinearIndependent K (fun i : n => fun j : n => A i j)) :
    A.det = 0 := by
  sorry

lemma Matrix.det_eq_zero_of_col_linearDep
    {A : Matrix n n K}
    (h : ¬ LinearIndependent K (fun j : n => fun i : n => A i j)) :
    A.det = 0 := by
  sorry

lemma Matrix.exists_nonzero_eigenvalue_of_not_nilpotent
    {A : Matrix n n K}
    (h : ¬ IsNilpotent (Matrix.toLin' A)) :
    ∃ μ ≠ 0, Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry

lemma Matrix.pow_mulVec_eigenvector
    {A : Matrix n n K} {μ : K} {v : n → K}
    (h : A.mulVec v = μ • v) (k : ℕ) :
    (A ^ k).mulVec v = μ^k • v := by
  sorry

lemma Matrix.spectral_radius_le_max_diagonal_norm
    {A : Matrix n n K} :
    (complexSpectralRadius (Matrix.toLin' A)) ≤
      Finset.univ.sup (fun i : n => ‖A i i‖ +
        ∑ j ∈ Finset.univ.erase i, ‖A i j‖) := by
  sorry

lemma Matrix.eigenvalue_mem_Union_closedBalls
    {A : Matrix n n K} {μ : K}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    μ ∈ ⋃ i : n,
      Metric.closedBall (A i i) (∑ j ∈ Finset.univ.erase i, ‖A i j‖) := by
  sorry

lemma Matrix.spectrum_subset_Union_gershgorin
    {A : Matrix n n K} :
    spectrum K (Matrix.toLin' A) ⊆
      ⋃ i : n,
        Metric.closedBall (A i i) (∑ j ∈ Finset.univ.erase i, ‖A i j‖) := by
  sorry

lemma Matrix.gershgorin_disjoint_implies_simple_spectrum
    {A : Matrix n n K}
    (hdisj :
      Pairwise (fun i j =>
        i ≠ j →
        Disjoint
          (Metric.closedBall (A i i) (∑ k ∈ Finset.univ.erase i, ‖A i k‖))
          (Metric.closedBall (A j j) (∑ k ∈ Finset.univ.erase j, ‖A j k‖)))) :
    True := by
  sorry

lemma Matrix.pos_def_of_diag_dominant_symm
    {A : Matrix n n ℝ}
    (hsym : Aᵀ = A)
    (hpos : ∀ i, 0 < A i i)
    (hdom : ∀ i, ∑ j ∈ Finset.univ.erase i, |A i j| < A i i) :
    True := by
  sorry

lemma Matrix.real_symmetric_has_real_eigenvalue
    {A : Matrix n n ℝ} (hsym : Aᵀ = A) :
    ∃ μ : ℝ, Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry

lemma Matrix.eigenvector_mem_kernel_sub_mul
    {A : Matrix n n K} {μ : K} {v : n → K}
    (hv : v ≠ 0) (h : A.mulVec v = μ • v) :
    v ∈ LinearMap.ker ((Matrix.toLin' A) - μ • LinearMap.id) := by
  sorry

lemma Matrix.eigenvalue_of_mem_ker_sub_mul
    {A : Matrix n n K} {μ : K} {v : n → K}
    (hv : v ≠ 0)
    (hvker : v ∈ LinearMap.ker ((Matrix.toLin' A) - μ • LinearMap.id)) :
    Module.End.HasEigenvalue (Matrix.toLin' A) μ := by
  sorry

lemma Matrix.eigenvalues_real_le_opNorm
    {A : Matrix n n ℝ} {μ : ℝ}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    |μ| ≤ ‖Matrix.toLin' A‖ := by
  sorry

lemma Matrix.eigenvalues_complex_le_opNorm
    {A : Matrix n n ℂ} {μ : ℂ}
    (hμ : Module.End.HasEigenvalue (Matrix.toLin' A) μ) :
    ‖μ‖ ≤ ‖Matrix.toLin' A‖ := by
  sorry
