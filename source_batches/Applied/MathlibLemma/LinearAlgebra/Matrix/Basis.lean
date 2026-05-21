import Mathlib

lemma Basis.toMatrix_congr_left
  {ι ι' κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M] [Module R M]
  (e₁ e₂ : Basis ι R M) (v : κ → M) (h : e₁ = e₂) :
  e₁.toMatrix v = e₂.toMatrix v := by
  sorry

lemma Basis.toMatrix_congr_right
  {ι ι' κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v₁ v₂ : κ → M) (h : v₁ = v₂) :
  e.toMatrix v₁ = e.toMatrix v₂ := by
  sorry

lemma Basis.toMatrix_comp_linear
  {ι κ : Type*} {R M N : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [AddCommMonoid N] [Module R N]
  (e : Basis ι R M) (f : M →ₗ[R] N) (v : κ → M) :
  e.toMatrix (fun i ↦ f (v i)) =
    (Basis.toMatrix (e.map f) v) := by
  sorry

lemma Basis.toMatrix_zero_family
  {ι κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] (e : Basis ι R M) :
  e.toMatrix (fun _ : κ ↦ (0 : M)) = 0 := by
  sorry

lemma Basis.toMatrix_single_column
  {ι : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] (e : Basis ι R M) (m : M) :
  e.toMatrix (fun _ : Unit ↦ m) = fun i _ ↦ e.repr m i := by
  sorry

lemma Basis.toMatrix_eq_zero_iff
  {ι κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] (e : Basis ι R M) (v : κ → M) :
  e.toMatrix v = 0 ↔ (∀ j, v j = 0) := by
  sorry

lemma Basis.toMatrix_injective_family
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.Injective (e.toMatrix : (κ → M) → Matrix ι κ R) := by
  sorry

lemma Basis.toMatrix_surjective_family
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.Surjective (e.toMatrix : (ι → M) → Matrix ι ι R) := by
  sorry

lemma Basis.toMatrix_equivFun_toMatrix
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  e.toMatrix (e.equivFun.symm) = 1 := by
  sorry

lemma Basis.toMatrix_eq_diagonal_iff_unitsSMul
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [DecidableEq ι]
  (e : Basis ι R M) (v : ι → M) (w : ι → R) :
  e.toMatrix v = Matrix.diagonal w →
    ∀ i, ∃ u : Rˣ, v i = (u : R) • e i := by
  sorry

lemma Basis.toMatrix_smul_right
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) (A : Matrix κ κ R) :
  e.toMatrix (fun j ↦ ∑ k, A k j • v k) =
    (e.toMatrix v) ⬝ A := by
  sorry

lemma Basis.toMatrix_sum_family
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v w : κ → M) :
  e.toMatrix (fun j ↦ v j + w j) =
    e.toMatrix v + e.toMatrix w := by
  sorry

lemma Basis.toMatrix_neg_family
  {ι κ : Type*} {R M : Type*} [Ring R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) :
  e.toMatrix (fun j ↦ - v j) =
    - e.toMatrix v := by
  sorry

lemma Basis.toMatrix_sub_family
  {ι κ : Type*} {R M : Type*} [Ring R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v w : κ → M) :
  e.toMatrix (fun j ↦ v j - w j) =
    e.toMatrix v - e.toMatrix w := by
  sorry

lemma Basis.toMatrix_smul_family
  {ι κ : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (c : R) (v : κ → M) :
  e.toMatrix (fun j ↦ c • v j) =
    c • e.toMatrix v := by
  sorry

lemma Basis.toMatrix_blockDiagonal
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : Sum ι κ → M) :
  e.toMatrix (fun s ↦ v (Sum.inl s)) =
    (e.toMatrix (fun s ↦ v (Sum.inl s))) := by
  sorry

lemma Basis.toMatrix_reindex_right
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : κ → M) (e' : κ ≃ κ) :
  e.toMatrix (v ∘ e'.symm) =
    (e.toMatrix v).reindexAlgEquiv _ _ (Equiv.refl ι) e' := by
  sorry

lemma Basis.toMatrix_transpose_eq_toMatrix_dual
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  (e.toMatrix e)ᵀ =
    (e.dualBasis.toMatrix e.dualBasis) := by
  sorry

lemma Basis.toMatrix_map_range_subtype
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (s : Set ι) (hs : s.Subsingleton → False) :
  (e.restrict s).toMatrix (fun i ↦ (e (Subtype.val i))) =
    1 := by
  sorry

lemma Basis.toMatrix_constr_apply_eq
  {ι κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) (f : κ → ι) :
  e.toMatrix (fun k ↦ v k) ⬝
    Matrix.of fun i j ↦ if h : f j = i then (1 : R) else 0 =
  e.toMatrix (fun j ↦ v j) := by
  sorry

lemma Basis.toMatrix_of_subsingleton_index
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [Subsingleton ι] [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : κ → M) :
  e.toMatrix v = 0 := by
  sorry

lemma Basis.toMatrix_eq_iff
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v w : κ → M) :
  e.toMatrix v = e.toMatrix w ↔ v = w := by
  sorry

lemma Basis.toMatrixEquiv_apply_eq_toMatrix
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : ι → M) :
  e.toMatrixEquiv v = e.toMatrix v := by
  sorry

lemma Basis.toMatrixEquiv_symm_apply
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (A : Matrix ι ι R) :
  e.toMatrixEquiv.symm A =
    fun j ↦ ∑ i, A i j • e i := by
  sorry

lemma Basis.toMatrixEquiv_isLinear
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  e.toMatrixEquiv.toLinearMap.toMatrix e e =
    1 := by
  sorry

lemma Basis.toMatrixEquiv_det_ne_zero
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) :
  Matrix.det (e.toMatrix e) ≠ 0 := by
  sorry

lemma Basis.toMatrix_eq_basis_toMatrix_equiv
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (b : Basis κ R M) (e' : κ ≃ ι) :
  e.toMatrix (fun i ↦ b (e'.symm i)) =
    Basis.toMatrix e b := by
  sorry

lemma Basis.toMatrix_comp_repr
  {ι κ : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (b : Basis κ R M) :
  e.toMatrix (fun i ↦ b i) =
    LinearMap.toMatrix b e (LinearEquiv.toLinearMap (b.equiv e)) := by
  sorry

lemma Basis.toMatrix_restrictScalars_injective
  {ι : Type*} {R S M : Type*} [CommRing R] [CommRing S]
  [Algebra R S] [AddCommGroup M] [Module S M] [Module R M]
  [IsScalarTower R S M] [NoZeroSMulDivisors R S]
  [Fintype ι] [DecidableEq ι]
  (b : Basis ι S M) :
  Function.Injective fun v ↦
    (algebraMap R S).mapMatrix ((b.restrictScalars R).toMatrix v) := by
  sorry

lemma Basis.toMatrix_span_eq
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : ι → M) :
  (Submodule.span R (Set.range v)) =
    ⊥ ↔ e.toMatrix v = 0 := by
  sorry

lemma Basis.toMatrix_rank_le_card_columns
  {ι κ : Type*} {R M : Type*} [Field R]
  [AddCommGroup M] [Module R M] [Fintype ι] [Fintype κ]
  (e : Basis ι R M) (v : κ → M) :
  FiniteDimensional.finrank R (Submodule.span R (Set.range v))
    ≤ Fintype.card κ := by
  sorry

lemma Basis.toMatrix_invertible_iff_isBasis
  {ι κ : Type*} {R M : Type*} [Field R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) (v : ι → M) :
  IsBasis R v ↔ IsUnit (e.toMatrix v).det := by
  sorry

lemma Basis.toMatrixUnitsSMul_det
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [DecidableEq ι] [Fintype ι]
  (e : Basis ι R M) (w : ι → Rˣ) :
  Matrix.det (e.toMatrix (e.unitsSMul w)) =
    ∏ i, (w i : R) := by
  sorry

lemma Basis.toMatrix_map_comp
  {ι : Type*} {R M N P : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  [AddCommMonoid N] [Module R N]
  [AddCommMonoid P] [Module R P]
  (bM : Basis ι R M) (f : M ≃ₗ[R] N) (g : N ≃ₗ[R] P) (v : ι → P) :
  (bM.map (g.trans f)).toMatrix v =
    bM.toMatrix (f.symm ∘ g.symm ∘ v) := by
  sorry

lemma Basis.toMatrix_map_id
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] (b : Basis ι R M) (v : ι → M) :
  (b.map (LinearEquiv.refl R M)).toMatrix v = b.toMatrix v := by
  sorry

lemma Basis.toMatrix_map_comp_symm
  {ι : Type*} {R M N : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  [AddCommMonoid N] [Module R N]
  (b : Basis ι R M) (f : M ≃ₗ[R] N) (v : ι → M) :
  (b.map f).toMatrix (f ∘ v) = b.toMatrix v := by
  sorry

lemma Basis.toMatrix_involutive_dual_dual
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  (e.dualBasis.dualBasis).toMatrix e =
    (e.toMatrix e)ᵀ := by
  sorry

lemma Basis.toMatrix_mulVec_toMatrixEquiv_symm
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : ι → M) :
  (e.toMatrix v).mulVec (fun i ↦ (1 : R)) =
    fun i ↦ e.repr (v i) i := by
  sorry

lemma Basis.toMatrixEquiv_symm_comp_toMatrixEquiv
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  e.toMatrixEquiv.symm.toLinearMap.comp
    e.toMatrixEquiv.toLinearMap =
    LinearMap.id := by
  sorry

lemma Basis.toMatrixEquiv_comp_toMatrixEquiv_symm
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  e.toMatrixEquiv.toLinearMap.comp
    e.toMatrixEquiv.symm.toLinearMap =
    LinearMap.id := by
  sorry

lemma Basis.toMatrixEquiv_det
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) :
  Matrix.det (LinearMap.toMatrix e e e.toMatrixEquiv.toLinearMap) = 1 := by
  sorry

lemma Basis.toMatrixEquiv_apply_basis
  {ι : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) :
  e.toMatrixEquiv e = 1 := by
  sorry

lemma Matrix.toLin_toMatrixEquiv
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Matrix.toLin e e (LinearMap.toMatrix e e e.toMatrixEquiv.toLinearMap) =
    e.toMatrixEquiv.toLinearMap := by
  sorry

lemma Basis.toMatrix_toMatrixEquiv_symm
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) (A : Matrix ι ι R) :
  e.toMatrix (e.toMatrixEquiv.symm A) = A := by
  sorry

lemma Basis.toMatrixEquiv_eq_iff
  {ι : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) (v w : ι → M) :
  e.toMatrixEquiv v = e.toMatrixEquiv w ↔ v = w := by
  sorry

lemma Basis.toMatrix_mulVec_basis_repr
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : ι → M) (m : M) :
  (e.toMatrix v).mulVec (e.repr m) =
    fun j ↦ e.repr (m) j := by
  sorry

lemma Basis.toMatrix_mulVec_basis_self
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : ι → M) (j : ι) :
  (e.toMatrix v).mulVec (fun i ↦ if i = j then (1 : R) else 0) =
    fun i ↦ e.repr (v j) i := by
  sorry

lemma Basis.toMatrixEquiv_isometry_finite
  {ι : Type*} {R : Type*} [IsROrC R]
  {M : Type*} [NormedAddCommGroup M] [NormedSpace R M]
  [FiniteDimensional R M] (e : Basis ι R M) :
  ∥LinearMap.toContinuousLinearMap e.toMatrixEquiv.toLinearMap∥ ≠ 0 := by
  sorry

lemma Basis.toMatrix_basis_change_assoc
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι] [DecidableEq ι]
  (b₁ b₂ b₃ : Basis ι R M) :
  b₁.toMatrix b₂ ⬝ b₂.toMatrix b₃ =
    b₁.toMatrix b₃ := by
  sorry

lemma Basis.toMatrix_basis_change_involutive
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι] [DecidableEq ι]
  (b₁ b₂ : Basis ι R M) :
  b₁.toMatrix b₂ ⬝ b₂.toMatrix b₁ = 1 := by
  sorry

lemma Basis.toMatrix_basis_change_det_mul
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι] [DecidableEq ι]
  (b₁ b₂ b₃ : Basis ι R M) :
  Matrix.det (b₁.toMatrix b₂) * Matrix.det (b₂.toMatrix b₃) =
    Matrix.det (b₁.toMatrix b₃) := by
  sorry

lemma Basis.toMatrix_basisFun_mul_toMatrix
  {ι : Type*} {R : Type*} [CommSemiring R]
  (b : Basis ι R (ι → R)) (A : Matrix ι ι R) :
  (Pi.basisFun R ι).toMatrix b ⬝ A =
    Matrix.of fun i j ↦ (b.repr (A.col j)) i := by
  sorry

lemma Basis.toMatrix_symm_apply
  {ι κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) (A : Matrix ι κ R) :
  e.toMatrixEquiv.symm A =
    fun j ↦ ∑ i, A i j • e i := by
  sorry

lemma Basis.toMatrix_invertible_det_ne_zero
  {ι : Type*} {R M : Type*} [CommRing R] [AddCommGroup M]
  [Module R M] [Fintype ι] [DecidableEq ι]
  (b b' : Basis ι R M) :
  Matrix.det (b.toMatrix b') ≠ 0 := by
  sorry

lemma Basis.toMatrixEquiv_comp_repr
  {ι : Type*} {R M : Type*} [Field R] [AddCommGroup M]
  [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  (e.toMatrixEquiv.toLinearMap.comp e.equivFun.symm.toLinearMap) =
    LinearMap.id := by
  sorry

lemma Basis.toMatrixEquiv_symm_comp_equivFun
  {ι : Type*} {R M : Type*} [Field R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  (e.equivFun.toLinearMap.comp e.toMatrixEquiv.symm.toLinearMap) =
    LinearMap.id := by
  sorry

lemma Basis.toMatrix_eq_diagonal_iff_isUnitSMul
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [DecidableEq ι]
  (e : Basis ι R M) (v : ι → M) :
  (∃ w : ι → Rˣ, e.toMatrix v = Matrix.diagonal (fun i ↦ (w i : R))) ↔
    ∀ i, ∃ u : Rˣ, v i = (u : R) • e i := by
  sorry

lemma Basis.toMatrix_basisFun
  {ι : Type*} {R : Type*} [CommSemiring R] :
  (Pi.basisFun R ι).toMatrix (Pi.basisFun R ι) = 1 := by
  sorry

lemma Basis.toMatrix_unitsSMul_inv
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [DecidableEq ι] [Fintype ι]
  (e : Basis ι R M) (w : ι → Rˣ) :
  Matrix.inv (e.toMatrix (e.unitsSMul w)) =
    Matrix.diagonal (fun i ↦ ((w i)⁻¹ : R)) := by
  sorry

lemma Basis.toMatrix_det_unitsSMul_isUnit
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [DecidableEq ι] [Fintype ι]
  (e : Basis ι R M) (w : ι → Rˣ) :
  IsUnit (Matrix.det (e.toMatrix (e.unitsSMul w))) := by
  sorry

lemma Basis.toMatrix_mul_toMatrix_assoc
  {ι κ τ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι] [Fintype κ]
  (b₁ : Basis ι R M) (b₂ : Basis κ R M) (b₃ : τ → M) :
  b₁.toMatrix b₂ ⬝ b₂.toMatrix b₃ = b₁.toMatrix b₃ := by
  sorry

lemma Basis.toMatrix_map_smul
  {ι : Type*} {R S M : Type*} [CommSemiring R] [Semiring S]
  [Algebra R S] [AddCommMonoid M] [Module S M]
  (b : Basis ι R S) (c : R) (v : ι → S) :
  b.toMatrix (fun i ↦ (algebraMap R S c) * v i) =
    (Algebra.leftMulMatrix b (algebraMap R S c)) ⬝ b.toMatrix v := by
  sorry

lemma Basis.toMatrix_map_add
  {ι : Type*} {R S M : Type*} [CommSemiring R] [Semiring S]
  [Algebra R S] (b : Basis ι R S) (v w : ι → S) :
  b.toMatrix (fun i ↦ v i + w i) =
    b.toMatrix v + b.toMatrix w := by
  sorry

lemma Basis.toMatrix_isUnitSMul_det
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) (w : ι → R)
  (hw : ∀ i, IsUnit (w i)) :
  Matrix.det (e.toMatrix (e.isUnitSMul hw)) =
    ∏ i, (w i) := by
  sorry

lemma Basis.toMatrix_isUnitSMul_isUnit_det
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) (w : ι → R)
  (hw : ∀ i, IsUnit (w i)) :
  IsUnit (Matrix.det (e.toMatrix (e.isUnitSMul hw))) := by
  sorry

lemma Basis.toMatrixEquiv_apply_piBasisFun
  {ι : Type*} {R : Type*} [CommSemiring R] :
  (Pi.basisFun R ι).toMatrixEquiv (fun i ↦ (Pi.basisFun R ι) i) = 1 := by
  sorry

lemma Basis.toMatrix_block_diagonal_family
  {ι κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] [DecidableEq κ]
  (e : Basis ι R M) (v : κ → ι → M) :
  e.toMatrix (fun ij ↦ v ij.snd ij.fst) =
    Matrix.of fun i j ↦ e.repr (v j.snd j.fst) i := by
  sorry

lemma Basis.toMatrixEquiv_smul
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (c : R) (v : ι → M) :
  e.toMatrixEquiv (fun i ↦ c • v i) =
    c • e.toMatrixEquiv v := by
  sorry

lemma Basis.toMatrixEquiv_neg
  {ι : Type*} {R M : Type*} [Ring R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : ι → M) :
  e.toMatrixEquiv (fun i ↦ - v i) =
    - e.toMatrixEquiv v := by
  sorry

lemma Basis.toMatrixEquiv_add
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v w : ι → M) :
  e.toMatrixEquiv (fun i ↦ v i + w i) =
    e.toMatrixEquiv v + e.toMatrixEquiv w := by
  sorry

lemma Basis.toMatrixEquiv_sub
  {ι : Type*} {R M : Type*} [Ring R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v w : ι → M) :
  e.toMatrixEquiv (fun i ↦ v i - w i) =
    e.toMatrixEquiv v - e.toMatrixEquiv w := by
  sorry

lemma Basis.toMatrixEquiv_injective
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.Injective e.toMatrixEquiv := by
  sorry

lemma Basis.toMatrixEquiv_surjective
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.Surjective e.toMatrixEquiv := by
  sorry

lemma Basis.toMatrixEquiv_left_inv
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.LeftInverse e.toMatrixEquiv.symm e.toMatrixEquiv := by
  sorry

lemma Basis.toMatrixEquiv_right_inv
  {ι : Type*} {R M : Type*} [Semiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.RightInverse e.toMatrixEquiv.symm e.toMatrixEquiv := by
  sorry

lemma Basis.toMatrixEquiv_comp
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  [Fintype ι] [Fintype κ]
  (e : Basis ι R M) (f : Basis κ R (ι → M)) (v : κ → ι → M) :
  e.toMatrixEquiv (fun i ↦ ∑ j, f.repr (v j i) j • e i) =
    (Matrix.blockDiagonal fun j ↦ e.toMatrix fun i ↦ v j i) := by
  sorry

lemma Basis.toMatrix_map_linearEquiv
  {ι : Type*} {R M N : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  [AddCommMonoid N] [Module R N]
  (eM : Basis ι R M) (eN : Basis ι R N)
  (f : M ≃ₗ[R] N) (v : ι → M) :
  eN.toMatrix (fun i ↦ f (v i)) =
    LinearMap.toMatrix eM eN f ⬝ eM.toMatrix v := by
  sorry

lemma Basis.toMatrix_perm_columns
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype κ]
  (e : Basis ι R M) (v : κ → M) (σ : Equiv.Perm κ) :
  e.toMatrix (fun j ↦ v (σ j)) =
    (e.toMatrix v) ⬝ Matrix.fromBlocks 0 0 0 1 := by
  sorry

lemma Basis.toMatrix_perm_rows
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) (σ : Equiv.Perm ι) :
  (e.reindex σ).toMatrix v =
    Matrix.fromBlocks 0 0 0 1 ⬝ e.toMatrix v := by
  sorry

lemma Basis.toMatrix_congr_equivFamily
  {ι κ κ' : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : κ → M) (e' : κ ≃ κ') :
  e.toMatrix (fun j ↦ v (e'.symm j)) =
    (e.toMatrix v).reindexAlgEquiv _ _ (Equiv.refl ι) e' := by
  sorry

lemma Basis.toMatrix_zero_det_iff_not_isBasis
  {ι : Type*} {R M : Type*} [Field R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) (v : ι → M) :
  Matrix.det (e.toMatrix v) = 0 ↔
    ¬ IsBasis R v := by
  sorry

lemma Basis.toMatrix_column_eq_repr
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : κ → M) (j : κ) :
  Matrix.col j (e.toMatrix v) =
    (e.repr (v j)) := by
  sorry

lemma Basis.toMatrix_row_eq_coord
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype κ]
  (e : Basis ι R M) (v : κ → M) (i : ι) :
  Matrix.row i (e.toMatrix v) =
    fun j ↦ e.repr (v j) i := by
  sorry

lemma Basis.toMatrix_map_subtype
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (s : Set ι) :
  (e.restrict s).toMatrix (fun i ↦ e i) =
    Matrix.submatrix (e.toMatrix e) (fun i ↦ (⟨i, ?_⟩ : s)) fun j ↦ j := by
  sorry

lemma Basis.toMatrixEquiv_map_submodule
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (P : Submodule R M) (h : (↑P : Set M).Finite) :
  ∃ (bP : Basis {x : M // x ∈ P} R P),
    True := by
  sorry

lemma Basis.toMatrix_repr_eq_id
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  LinearMap.toMatrix e e e.repr = 1 := by
  sorry

lemma Basis.toMatrixEquiv_repr_comp
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  LinearMap.toMatrix e e
    (e.toMatrixEquiv.toLinearMap.comp e.equivFun.symm.toLinearMap) =
    1 := by
  sorry

lemma Basis.toMatrix_constr_eq
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) :
  e.toMatrix v =
    LinearMap.toMatrix e e (e.constr _ v) := by
  sorry

lemma Basis.toMatrix_comp_constr
  {ι κ : Type*} {R M N : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  [AddCommMonoid N] [Module R N] [Fintype ι]
  (e : Basis ι R M) (f : M →ₗ[R] N) (v : κ → M) :
  e.toMatrix (fun j ↦ f (v j)) =
    LinearMap.toMatrix e e (f.comp (e.constr _ v)) := by
  sorry

lemma Basis.toMatrix_constr_comp
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) (g : κ → κ) :
  e.toMatrix (fun j ↦ v (g j)) =
    LinearMap.toMatrix e e (e.constr _ (fun j ↦ v (g j))) := by
  sorry

lemma Basis.toMatrix_constr_injective
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.Injective fun v : κ → M ↦ e.constr _ v := by
  sorry

lemma Basis.toMatrix_subtype_basis
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M]
  (e : Basis ι R M) (s : Set ι) :
  (e.restrict s).toMatrix (fun i ↦ (e i)) =
    1 := by
  sorry

lemma Basis.toMatrix_subtype_invertible
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι] [DecidableEq ι]
  (e : Basis ι R M) (s : Set ι) [Fintype s] :
  IsUnit (Matrix.det ((e.restrict s).toMatrix fun i ↦ e i)) := by
  sorry