import Mathlib

@[simp]
lemma LinearMap.trace_zero_of_subsingleton
    {R M : Type*} [CommSemiring R] [Subsingleton M] [AddCommMonoid M] [Module R M] :
    LinearMap.trace R M 0 = 0 := by
  sorry

lemma LinearMap.trace_eq_zero_of_subsingleton
    {R M : Type*} [CommSemiring R] [Subsingleton M] [AddCommMonoid M] [Module R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M f = 0 := by
  sorry

lemma LinearMap.trace_eq_zero_of_isEmpty_index
    {R : Type*} [CommSemiring R]
    {ι : Type*} [IsEmpty ι] {M : Type*} [AddCommMonoid M] [Module R M]
    (b : Basis ι R M) (f : M →ₗ[R] M) :
    LinearMap.trace R M f = 0 := by
  sorry

lemma LinearMap.trace_eq_sum_diagonal
    {R : Type*} [CommSemiring R]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    {M : Type*} [AddCommMonoid M] [Module R M]
    (b : Basis ι R M) (f : M →ₗ[R] M) :
    LinearMap.trace R M f =
      ∑ i, (LinearMap.toMatrix b b f) i i := by
  sorry

lemma LinearMap.trace_eq_sum_apply_basis
    {R : Type*} [CommSemiring R]
    {ι : Type*} [DecidableEq ι] [Fintype ι]
    {M : Type*} [AddCommMonoid M] [Module R M]
    (b : Basis ι R M) (f : M →ₗ[R] M) :
    LinearMap.trace R M f =
      ∑ i, b.repr (f (b i)) i := by
  sorry

lemma LinearMap.trace_ofLinearEquiv_eq
    {R : Type*} [CommSemiring R]
    {M N : Type*} [AddCommMonoid M] [AddCommMonoid N]
    [Module R M] [Module R N]
    (e : M ≃ₗ[R] N) (f : M →ₗ[R] M) :
    LinearMap.trace R N (e.conj f) = LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_conj'_id
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M ((LinearEquiv.refl R M).conj f) = LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_conj_conj
    {R : Type*} [CommSemiring R]
    {M N P : Type*} [AddCommMonoid M] [AddCommMonoid N] [AddCommMonoid P]
    [Module R M] [Module R N] [Module R P]
    (e₁ : M ≃ₗ[R] N) (e₂ : N ≃ₗ[R] P) (f : M →ₗ[R] M) :
    LinearMap.trace R P ((e₂.trans (e₁.trans (e₁.symm)).trans e₂.symm).conj ((e₁.conj f))) =
      LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_comp_self
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M (f ∘ₗ f) =
      LinearMap.trace R M (f * f) := by
  sorry

lemma LinearMap.trace_pow_succ
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) (n : ℕ) :
    LinearMap.trace R M (f ^ (n + 1)) =
      LinearMap.trace R M (f ∘ₗ f ^ n) := by
  sorry

lemma LinearMap.trace_pow_mul_comm
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) (n : ℕ) :
    LinearMap.trace R M (f ^ (n + 1)) =
      LinearMap.trace R M (f ^ n * f) := by
  sorry

lemma LinearMap.trace_eq_zero_of_nilpotent
    {R : Type*} [IsDomain R]
    {M : Type*} [AddCommGroup M] [Module R M]
    [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) (h : IsNilpotent f) :
    LinearMap.trace R M f = 0 := by
  sorry

lemma LinearMap.trace_eq_zero_of_isUnit_minpoly
    {R : Type*} [CommRing R] [IsDomain R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M)
    (h : IsUnit (Polynomial.aeval f (Polynomial.X : Polynomial R))) :
    LinearMap.trace R M f = 0 := by
  sorry

lemma LinearMap.trace_eq_sum_eigenvalues
    {R : Type*} [IsAlgClosed R] [CharZero R]
    {M : Type*} [AddCommGroup M] [Module R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M f =
      (∑ λi : (f.toLinearMap.eigenvalues.toMultiset), i.1) := by
  sorry

lemma LinearMap.trace_comp_eq_trace_comp_symm
    {R : Type*} [CommSemiring R]
    {M N : Type*} [AddCommMonoid M] [AddCommMonoid N]
    [Module R M] [Module R N]
    (f : M →ₗ[R] N) (g : N →ₗ[R] M)
    [Module.Free R M] [Module.Free R N] [Module.Finite R M] [Module.Finite R N] :
    LinearMap.trace R M (g ∘ₗ f) = LinearMap.trace R N (f ∘ₗ g) := by
  sorry

lemma LinearMap.trace_mul_eq_trace_mul
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (f g : M →ₗ[R] M) :
    LinearMap.trace R M (f * g) = LinearMap.trace R M (g * f) := by
  sorry

lemma LinearMap.trace_basisChange
    {R : Type*} [CommSemiring R]
    {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    {M : Type*} [AddCommMonoid M] [Module R M]
    (b : Basis ι R M) (c : Basis κ R M) (f : M →ₗ[R] M) :
    Matrix.trace (LinearMap.toMatrix b b f) =
      Matrix.trace (LinearMap.toMatrix c c f) := by
  sorry

lemma LinearMap.trace_eq_trace_of_linearIsometry
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N]
    [InnerProductSpace R M] [InnerProductSpace R N]
    (e : M ≃ₗᵢ[R] N) (f : M →ₗ[R] M) :
    LinearMap.trace R N (e.toLinearIsometry.toLinearEquiv.conj f) =
      LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_tensor_id
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N]
    [Module.Free R M] [Module.Finite R M]
    [Module.Free R N] [Module.Finite R N]
    (f : M →ₗ[R] M) :
    LinearMap.trace R (M ⊗[R] N) (LinearMap.map f (LinearMap.id)) =
      (LinearMap.trace R M f) * (LinearMap.trace R N (LinearMap.id)) := by
  sorry

lemma LinearMap.trace_id_tensor
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N]
    [Module.Free R M] [Module.Finite R M]
    [Module.Free R N] [Module.Finite R N]
    (g : N →ₗ[R] N) :
    LinearMap.trace R (M ⊗[R] N) (LinearMap.map (LinearMap.id) g) =
      (LinearMap.trace R M (LinearMap.id)) * (LinearMap.trace R N g) := by
  sorry

lemma LinearMap.trace_tensorProduct_eq_mul_finrank
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N]
    [Module.Free R M] [Module.Finite R M]
    [Module.Free R N] [Module.Finite R N] :
    LinearMap.trace R (M ⊗[R] N) (LinearMap.id) =
      (finrank R M : R) * (finrank R N : R) := by
  sorry

lemma LinearMap.trace_id_eq_rank_matrix
    {R : Type*} [Field R]
    {n : Type*} [Fintype n] [DecidableEq n] :
    LinearMap.trace R (n → R) (LinearMap.id) =
      (Fintype.card n : R) := by
  sorry

lemma LinearMap.trace_comp_eq_trace_comp_mul
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    [Module.Free R M] [Module.Finite R M]
    (f g : M →ₗ[R] M) :
    LinearMap.trace R M (f ∘ₗ g) =
      LinearMap.trace R M (g ∘ₗ f) := by
  sorry

lemma LinearMap.trace_eq_trace_of_eq_on_submodule_top
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M]
    (f g : M →ₗ[R] M)
    (h : ∀ x, f x = g x) :
    LinearMap.trace R M f = LinearMap.trace R M g := by
  sorry

lemma LinearMap.trace_eq_sum_trace_restrict
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (p q : Submodule R M) (hpq : p ⊓ q = ⊥) (hSup : p ⊔ q = ⊤)
    [Module.Free R p] [Module.Free R q] [Module.Finite R p] [Module.Finite R q]
    (f : M →ₗ[R] M) (hf₁ : f.range ≤ p ⊔ q) :
    LinearMap.trace R M f =
      LinearMap.trace R p (Submodule.restrictScalarsSubmodule f p) +
        LinearMap.trace R q (Submodule.restrictScalarsSubmodule f q) := by
  sorry

lemma LinearMap.trace_comp_eq_zero_of_image_le_ker
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (f g : M →ₗ[R] M) (h : f.range ≤ g.ker)
    [Module.Free R M] [Module.Finite R M] :
    LinearMap.trace R M (g ∘ₗ f) = 0 := by
  sorry

lemma LinearMap.trace_add_comp_self
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f g : M →ₗ[R] M) :
    LinearMap.trace R M ((f + g) ∘ₗ (f + g)) =
      LinearMap.trace R M (f ∘ₗ f) +
        2 * LinearMap.trace R M (f ∘ₗ g) +
        LinearMap.trace R M (g ∘ₗ g) := by
  sorry

lemma LinearMap.trace_restrict_submodule_eq
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] (p : Submodule R M)
    [Module.Free R p] [Module.Finite R p]
    (f : M →ₗ[R] M) (hf : ∀ x ∈ p, f x ∈ p) :
    LinearMap.trace R p (Submodule.restrict f hf) =
      LinearMap.trace R M (Submodule.subtype p ∘ₗ f ∘ₗ p.subtype.restrictScalars) := by
  sorry

lemma LinearMap.trace_restrict_top
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] (f : M →ₗ[R] M) :
    LinearMap.trace R ⊤ (Submodule.restrictScalarsTop f) = LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_restrict_bot
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] (f : M →ₗ[R] M) :
    LinearMap.trace R ⊥ (Submodule.restrictScalarsBot f) = 0 := by
  sorry

lemma LinearMap.trace_comp_conj
    {R : Type*} [CommSemiring R]
    {M : Type*} [AddCommMonoid M] [Module R M]
    (e : M ≃ₗ[R] M) (f g : M →ₗ[R] M) :
    LinearMap.trace R M (e.conj (f ∘ₗ g)) =
      LinearMap.trace R M ((e.conj f) ∘ₗ (e.conj g)) := by
  sorry

lemma LinearMap.trace_add_id_mul
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M (LinearMap.id + f) =
      (finrank R M : R) + LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_id_sub
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M (LinearMap.id - f) =
      (finrank R M : R) - LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_comp_eq_traceCompOpp
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (f g h : M →ₗ[R] M) :
    LinearMap.trace R M (f ∘ₗ g ∘ₗ h) =
      LinearMap.trace R M (h ∘ₗ g ∘ₗ f) := by
  sorry

lemma LinearMap.trace_algebraMap_smul_end
    {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
    {M : Type*} [AddCommGroup M] [Module R M] [Module A M]
    [IsScalarTower R A M]
    [Module.Free A M] [Module.Finite A M]
    (a : A) :
    LinearMap.trace A M (a • (LinearMap.id : M →ₗ[A] M)) =
      (Module.Free.finrank A M : A) * a := by
  sorry

lemma LinearMap.trace_algebraMap_center
    {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
    {M : Type*} [AddCommGroup M] [Module A M]
    [Module.Free A M] [Module.Finite A M]
    (r : R) :
    LinearMap.trace A M ((algebraMap R A r) • (LinearMap.id : M →ₗ[A] M)) =
      (algebraMap R A ((finrank A M : A) * (algebraMap R A r))) := by
  sorry

lemma LinearMap.trace_eq_algebra_trace
    {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
    [FiniteDimensional R A]
    (f : A →ₗ[R] A) :
    LinearMap.trace R A f = Algebra.trace R A f := by
  sorry

lemma LinearMap.trace_ker_eq_zero_of_rank_lt
    {R : Type*} [Field R]
    {M : Type*} [AddCommVectorSpace R M]
    (f : M →ₗ[R] M) (h : (finrank R (LinearMap.ker f)) ≠ 0) :
    LinearMap.trace R M f = 0 := by
  sorry

lemma LinearMap.trace_blockDiagonal
    {R : Type*} [CommRing R]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    {M : ι → Type*} [∀ i, AddCommGroup (M i)] [∀ i, Module R (M i)]
    [∀ i, Module.Free R (M i)] [∀ i, Module.Finite R (M i)]
    (f : ∀ i, M i →ₗ[R] M i) :
    LinearMap.trace R (∀ i, M i)
      (LinearMap.blockDiagonal f) =
      ∑ i, LinearMap.trace R (M i) (f i) := by
  sorry

lemma LinearMap.trace_directSum
    {R : Type*} [CommRing R]
    {ι : Type*} [Fintype ι]
    {M : ι → Type*} [∀ i, AddCommGroup (M i)] [∀ i, Module R (M i)]
    [∀ i, Module.Free R (M i)] [∀ i, Module.Finite R (M i)]
    (f : ∀ i, M i →ₗ[R] M i) :
    LinearMap.trace R (DirectSum ι M)
      (LinearMap.directSum f) =
      ∑ i, LinearMap.trace R (M i) (f i) := by
  sorry

lemma LinearMap.trace_blockMat_eq_sum
    {R : Type*} [CommRing R]
    {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix n n R) :
    (Matrix.blockDiagonal ![A, B]).trace = A.trace + B.trace := by
  sorry

lemma LinearMap.trace_mulBlockDiagonal_comm
    {R : Type*} [CommRing R]
    {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix m m R)
    (C : Matrix n n R) (D : Matrix n n R) :
    (Matrix.blockDiagonal ![A, C] * Matrix.blockDiagonal ![B, D]).trace =
      (Matrix.blockDiagonal ![B, D] * Matrix.blockDiagonal ![A, C]).trace := by
  sorry

lemma LinearMap.trace_diagMatrix
    {R : Type*} [CommRing R]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (d : ι → R) :
    (Matrix.diagonal d).trace = ∑ i, d i := by
  sorry

lemma LinearMap.trace_blockId
    {R : Type*} [CommRing R]
    {m n : ℕ} :
    (Matrix.blockDiagonal ![(1 : Matrix (Fin m) (Fin m) R),
                             (1 : Matrix (Fin n) (Fin n) R)]).trace =
      (m + n : R) := by
  sorry

lemma LinearMap.trace_tensorProduct_id_id
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N] [Module R M] [Module R N]
    [Module.Free R M] [Module.Free R N] [Module.Finite R M] [Module.Finite R N] :
    LinearMap.trace R (M ⊗[R] N) (LinearMap.id) =
      (LinearMap.trace R M (LinearMap.id)) *
        (LinearMap.trace R N (LinearMap.id)) := by
  sorry

lemma LinearMap.trace_endMul_left
    {R : Type*} [CommRing R]
    {A : Type*} [Semiring A] [Algebra R A]
    [FiniteDimensional R A]
    (a : A) :
    LinearMap.trace R A (Algebra.lmul R A a) =
      Algebra.trace R A a := by
  sorry

lemma LinearMap.trace_endMul_right
    {R : Type*} [CommRing R]
    {A : Type*} [Semiring A] [Algebra R A]
    [FiniteDimensional R A]
    (a : A) :
    LinearMap.trace R A (Algebra.lmul R A a ∘ₗ
      (LinearMap.id)) = Algebra.trace R A a := by
  sorry

lemma LinearMap.trace_id_eq_dim
    {K : Type*} [Field K]
    {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V] :
    LinearMap.trace K V (LinearMap.id) = (finrank K V : K) := by
  sorry

lemma LinearMap.trace_eq_zero_of_trace_mul_eq_zero
    {R : Type*} [CommRing R] [IsDomain R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f g : M →ₗ[R] M)
    (h : LinearMap.trace R M (f ∘ₗ g) = 0)
    (hg : LinearMap.trace R M g ≠ 0) :
    LinearMap.trace R M f = 0 := by
  sorry

lemma LinearMap.trace_sum
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    {ι : Type*} [Fintype ι]
    (f : ι → M →ₗ[R] M) :
    LinearMap.trace R M (∑ i, f i) =
      ∑ i, LinearMap.trace R M (f i) := by
  sorry

lemma LinearMap.trace_smul
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (r : R) (f : M →ₗ[R] M) :
    LinearMap.trace R M (r • f) =
      r * LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_eq_zero_of_trace_mul_self_eq_zero
    {R : Type*} [CommRing R] [IsDomain R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M)
    (h : LinearMap.trace R M (f ∘ₗ f) = 0) :
    LinearMap.trace R M f = 0 := by
  sorry

lemma LinearMap.trace_restrict_scalars_injective
    {R S : Type*} [CommSemiring R] [CommSemiring S] [Algebra R S]
    {M : Type*} [AddCommMonoid M] [Module S M]
    [Module R M] [IsScalarTower R S M]
    [Module.Free S M] [Module.Finite S M]
    (f g : M →ₗ[S] M)
    (h : LinearMap.trace S M f = LinearMap.trace S M g) :
    (LinearMap.trace R M (f.restrictScalars R)) =
      LinearMap.trace R M (g.restrictScalars R) := by
  sorry

lemma LinearMap.trace_symm_of_bilinearForm
    {R : Type*} [Field R]
    {M : Type*} [AddCommVectorSpace R M]
    (B : BilinForm R M) (f : M →ₗ[R] M)
    (h : ∀ x y, B (f x) y = B x (f y)) :
    LinearMap.trace R M f =
      LinearMap.trace R M (B.toLinearIsometryEquiv.conj f) := by
  sorry

lemma LinearMap.trace_symmLinear
    {R : Type*} [Field R]
    {M : Type*} [AddCommVectorSpace R M]
    (B : BilinForm R M)
    (f : M →ₗ[R] M) (hf : LinearIsometrySymmetric B f) :
    LinearMap.trace R M f = LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_mul_scalarMatrix
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (r : R) :
    ((r • (1 : Matrix n n R))).trace = (Fintype.card n : R) * r := by
  sorry

lemma LinearMap.trace_blockMatrix_2x2
    {R : Type*} [CommRing R]
    {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix m n R)
    (C : Matrix n m R) (D : Matrix n n R) :
    (Matrix.fromBlocks A B C D).trace = A.trace + D.trace := by
  sorry

lemma LinearMap.trace_blockMatrix_upperTriangular
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (U : Matrix n n R) (N : Matrix n n R)
    (hN : N.IsUpperTriangular ∧ (∀ i, N i i = 0)) :
    (U + N).trace = U.trace := by
  sorry

lemma LinearMap.trace_ringEnd_mul
    {R : Type*} [CommRing R]
    (f g : RingEnd R) :
    LinearMap.trace R R (f.toLinearMap ∘ₗ g.toLinearMap) =
      LinearMap.trace R R (g.toLinearMap ∘ₗ f.toLinearMap) := by
  sorry

lemma LinearMap.trace_endAlg_hom_comp
    {R A : Type*} [CommRing R] [CommRing A] [Algebra R A]
    [FiniteDimensional R A]
    (f : A →ₐ[R] A) :
    LinearMap.trace R A f.toLinearMap =
      Algebra.trace R A f.toLinearMap := by
  sorry

lemma LinearMap.trace_range_le
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (f : M →ₗ[R] M) (p : Submodule R M) (hp : f.range ≤ p)
    [Module.Free R p] [Module.Finite R p] :
    LinearMap.trace R p (Submodule.restrictRange f p hp) =
      LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_eq_trace_of_injective_conj
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    [Module R M] [Module R N]
    (e : M ≃ₗ[R] N) (f : M →ₗ[R] M)
    (h : Function.Injective e) :
    LinearMap.trace R N (e.conj f) = LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_pow_commute
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f g : M →ₗ[R] M) (hfg : f * g = g * f) (n : ℕ) :
    LinearMap.trace R M ((f + g) ^ n) =
      ∑ k in Finset.range (n + 1),
        (Nat.choose n k : R) *
          LinearMap.trace R M (f ^ k * g ^ (n - k)) := by
  sorry

lemma LinearMap.trace_symm_of_orthogonal
    {R : Type*} [IsROrC R]
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) (hf : LinearIsometry f f.adjoint) :
    LinearMap.trace R M f =
      LinearMap.trace R M f.adjoint := by
  sorry

lemma LinearMap.trace_alt_of_skewAdjoint
    {R : Type*} [IsROrC R]
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) (hf : f.adjoint = -f) :
    LinearMap.trace R M f ∈ Set.Icc (0 : R) 0 := by
  sorry

lemma LinearMap.trace_real_symmetric_nonneg
    {M : Type*} [AddCommGroup M] [Module ℝ M] [InnerProductSpace ℝ M]
    [FiniteDimensional ℝ M]
    (f : M →ₗ[ℝ] M) (hf : f.adjoint = f) :
    0 ≤ LinearMap.trace ℝ M f := by
  sorry

lemma LinearMap.trace_isROrC_selfAdjoint_real
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace ℝ M]
    [FiniteDimensional ℝ M]
    (f : M →ₗ[ℝ] M) (hf : f.adjoint = f) :
    LinearMap.trace ℝ M f ∈ Set.Icc (0 : ℝ) (Real.norm (LinearMap.trace ℝ M f)) := by
  sorry

lemma LinearMap.trace_mul_aeval_eq
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) (p : Polynomial R) :
    LinearMap.trace R M (Polynomial.aeval f p) =
      Polynomial.eval₂ (fun r => r * LinearMap.trace R M (LinearMap.id)) f p := by
  sorry

lemma LinearMap.trace_nilpotent_isRoot_charpoly
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) (hf : IsNilpotent f) :
    Polynomial.IsRoot (LinearMap.charpoly f) 0 := by
  sorry

lemma LinearMap.trace_eq_coeff_charpoly
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M f =
      - Polynomial.coeff (LinearMap.charpoly f) 1 := by
  sorry

lemma LinearMap.trace_map_submodule_quotient
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (p : Submodule R M)
    [Module.Free R M] [Module.Finite R M] [Module.Free R p] [Module.Finite R p]
    (f : M →ₗ[R] M) (hf : ∀ x ∈ p, f x ∈ p)
    [Module.Free R (M ⧸ p)] [Module.Finite R (M ⧸ p)] :
    LinearMap.trace R M f =
      LinearMap.trace R p (Submodule.restrict f hf) +
        LinearMap.trace R (M ⧸ p) (Submodule.mapQ f p hf) := by
  sorry

lemma LinearMap.trace_pos_of_posDef
    {R : Type*} [IsROrC R]
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace R M]
    [FiniteDimensional R M]
    (f : M →ₗ[R] M)
    (hf : ∀ x ≠ 0, 0 < ⟪f x, x⟫_R) :
    0 < LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_neg
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] :
    LinearMap.trace R M (-LinearMap.id : M →ₗ[R] M) =
      -(finrank R M : R) := by
  sorry

lemma LinearMap.trace_smul_id
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (r : R) :
    LinearMap.trace R M (r • (LinearMap.id : M →ₗ[R] M)) =
      (finrank R M : R) * r := by
  sorry

lemma LinearMap.trace_id_smul
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] :
    LinearMap.trace R M (LinearMap.id : M →ₗ[R] M) =
      (finrank R M : R) := by
  sorry

lemma LinearMap.trace_mul_commute_pow
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (f g : M →ₗ[R] M)
    (h : Commute f g) (n : ℕ) :
    LinearMap.trace R M (f * g ^ n) =
      LinearMap.trace R M (g ^ n * f) := by
  sorry

lemma LinearMap.trace_symm_of_symmMatrix
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (hA : A.IsSymm) :
    (A.trace) = (Aᵀ.trace) := by
  sorry

lemma LinearMap.trace_skewSymm
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (hA : A.IsSkewSymm) :
    A.trace = 0 := by
  sorry

lemma LinearMap.trace_adjoint_eq_conj_trace
    {𝕜 : Type*} [IsROrC 𝕜]
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace 𝕜 M]
    [FiniteDimensional 𝕜 M]
    (f : M →ₗ[𝕜] M) :
    LinearMap.trace 𝕜 M f.adjoint = IsROrC.conj (LinearMap.trace 𝕜 M f) := by
  sorry

lemma LinearMap.trace_real_adjoint_eq_trace
    {M : Type*} [NormedAddCommGroup M] [InnerProductSpace ℝ M]
    [FiniteDimensional ℝ M]
    (f : M →ₗ[ℝ] M) :
    LinearMap.trace ℝ M f.adjoint = LinearMap.trace ℝ M f := by
  sorry

lemma LinearMap.trace_comp_lie
    {R : Type*} [CommRing R]
    {L : Type*} [LieRing L] [LieAlgebra R L]
    [FiniteDimensional R L] :
    LinearMap.trace R L (LieAlgebra.toEndomorphism R) = 0 := by
  sorry

lemma LinearMap.trace_lie_representation
    {R : Type*} [CommRing R]
    {L : Type*} [LieRing L] [LieAlgebra R L]
    {M : Type*} [AddCommGroup M] [Module R M] [LieAlgebra.Module R L M]
    [FiniteDimensional R M] (x : L) :
    LinearMap.trace R M (LieModule.lieLinearMap R L M x) = 0 := by
  sorry

lemma LinearMap.trace_semisimple_decomposition
    {R : Type*} [Field R]
    {M : Type*} [AddCommVectorSpace R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) (s n : M →ₗ[R] M)
    (hsn : f = s + n) (hs : IsSemisimple s) (hn : IsNilpotent n)
    (hcomm : s * n = n * s) :
    LinearMap.trace R M f = LinearMap.trace R M s := by
  sorry

lemma LinearMap.trace_rank_one
    {R : Type*} [Field R]
    {M : Type*} [AddCommVectorSpace R M] [FiniteDimensional R M]
    (v w : M) :
    LinearMap.trace R M (LinearMap.smulRight (LinearMap.proj (Submodule.span R {v}) _) w) =
      (InnerProductSpace.isROrC? (v) (w)) := by
  sorry

lemma LinearMap.trace_equiv_subSingleton
    {R : Type*} [CommSemiring R]
    {M N : Type*} [Subsingleton M] [Subsingleton N]
    [AddCommMonoid M] [AddCommMonoid N] [Module R M] [Module R N]
    (e : M ≃ₗ[R] N) :
    LinearMap.trace R M (LinearMap.id) = LinearMap.trace R N (LinearMap.id) := by
  sorry

lemma LinearMap.trace_comp_bijective
    {R : Type*} [CommRing R]
    {M N : Type*} [AddCommGroup M] [AddCommGroup N] [Module R M] [Module R N]
    (f : M →ₗ[R] N) (g : N →ₗ[R] M)
    (hf : Function.Bijective f) (hg : Function.Bijective g) :
    LinearMap.trace R M (g ∘ₗ f) = LinearMap.trace R N (f ∘ₗ g) := by
  sorry

lemma LinearMap.trace_mul_scalar
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    (r : R) (f : M →ₗ[R] M) :
    LinearMap.trace R M (LinearMap.smulRight f r) =
      r * LinearMap.trace R M f := by
  sorry

lemma LinearMap.trace_trivialModule
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Subsingleton M]
    (f : M →ₗ[R] M) :
    LinearMap.trace R M f = 0 := by
  sorry

lemma LinearMap.trace_eq_zero_of_involutive_neg
    {R : Type*} [CommRing R] [CharZero R]
    {M : Type*} [AddCommGroup M] [Module R M] [FiniteDimensional R M]
    (f : M →ₗ[R] M) (h : f ∘ₗ f = -LinearMap.id) :
    LinearMap.trace R M f = 0 := by
  sorry

lemma LinearMap.trace_matrix_conjSimilarity
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (P A : Matrix n n R) (hP : IsUnit P.det) :
    (P * A * P⁻¹).trace = A.trace := by
  sorry

lemma LinearMap.trace_isometryMatrix
    {R : Type*} [LinearOrderedField R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (hA : Aᵀ ⬝ A = 1) :
    A.trace = (Matrix.eigenvalues A).sum := by
  sorry

lemma LinearMap.trace_involutive_matrix
    {R : Type*} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (hA : A ⬝ A = 1) :
    A.trace = (Fintype.card n : R) - Matrix.rank (1 - A) := by
  sorry