import Mathlib

/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/

-- 1. Determinant of a block diagonal matrix with 2 blocks agrees with more general lemma
lemma Matrix.det_blockDiagonal_fin_two {R} [CommRing R]
    {n m : Type*} [Fintype n] [DecidableEq n] [Fintype m] [DecidableEq m]
    (A : Matrix n n R) (B : Matrix m m R) :
    (Matrix.blockDiagonal (fun b : Fin 2 =>
      match b with
      | 0 => A
      | 1 => B)).det = A.det * B.det := by
  sorry

-- 2. Determinant of a permutation matrix is the sign
lemma Matrix.det_permutationMatrix {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (σ : Equiv.Perm n) :
    (Matrix.permMatrix σ).det = (σ.sign : R) := by
  sorry

-- 3. Determinant of scalar matrix
lemma Matrix.det_scalar {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (a : R) :
    (Matrix.scalar n a).det = a ^ Fintype.card n := by
  sorry

-- 4. Determinant of scalar plus matrix when scalar is zero
lemma Matrix.det_scalar_add_eq_det {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    (Matrix.scalar n (0 : R) + A).det = A.det := by
  sorry

-- 5. Determinant of diagonal plus strictly upper triangular is same as diagonal
lemma Matrix.det_diagonal_add_strictUpperTriangular
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (d : n → R) (U : Matrix n n R)
    (hU : ∀ i j, i ≤ j → i ≠ j → U i j = 0) :
    (Matrix.diagonal d + U).det = ∏ i, d i := by
  sorry

-- 6. Determinant of diagonal plus strictly lower triangular is same as diagonal
lemma Matrix.det_diagonal_add_strictLowerTriangular
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (d : n → R) (L : Matrix n n R)
    (hL : ∀ i j, j ≤ i → i ≠ j → L i j = 0) :
    (Matrix.diagonal d + L).det = ∏ i, d i := by
  sorry

-- 7. Determinant of upper triangular matrix equals product of diagonal
lemma Matrix.det_upperTriangular
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (hA : ∀ i j, i > j → A i j = 0) :
    A.det = ∏ i, A i i := by
  sorry

-- 8. Determinant of lower triangular matrix equals product of diagonal
lemma Matrix.det_lowerTriangular
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (hA : ∀ i j, j > i → A i j = 0) :
    A.det = ∏ i, A i i := by
  sorry

-- 9. Determinant is invariant under left multiplication by elementary row-add matrix
lemma Matrix.det_mul_elem_addRow
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i j : n) (hij : i ≠ j) (c : R) :
    (Matrix.elemAddRow i j c * A).det = A.det := by
  sorry

-- 10. Determinant is invariant under right multiplication by elementary col-add matrix
lemma Matrix.det_elem_addCol_mul
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i j : n) (hij : i ≠ j) (c : R) :
    (A * Matrix.elemAddCol i j c).det = A.det := by
  sorry

-- 11. Determinant scales under left multiplication by row-scaling matrix
lemma Matrix.det_mul_elem_mulRow
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i : n) (c : R) :
    (Matrix.elemMulRow i c * A).det = c * A.det := by
  sorry

-- 12. Determinant scales under right multiplication by col-scaling matrix
lemma Matrix.det_elem_mulCol_mul
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i : n) (c : R) :
    (A * Matrix.elemMulCol i c).det = c * A.det := by
  sorry

-- 13. Determinant changes sign under row swap matrix on the left
lemma Matrix.det_mul_elem_swapRow
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i j : n) (hij : i ≠ j) :
    (Matrix.elemSwapRow i j * A).det = (-1 : R) * A.det := by
  sorry

-- 14. Determinant changes sign under col swap matrix on the right
lemma Matrix.det_elem_swapCol_mul
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i j : n) (hij : i ≠ j) :
    (A * Matrix.elemSwapCol i j).det = (-1 : R) * A.det := by
  sorry

-- 15. Determinant of a matrix with two proportional rows is zero
lemma Matrix.det_eq_zero_of_two_rows_proportional
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i j : n) (hij : i ≠ j) (c : R)
    (h : A i = fun k => c * A j k) :
    A.det = 0 := by
  sorry

-- 16. Determinant of a matrix with two proportional columns is zero
lemma Matrix.det_eq_zero_of_two_cols_proportional
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (i j : n) (hij : i ≠ j) (c : R)
    (h : ∀ k, A k i = c * A k j) :
    A.det = 0 := by
  sorry

-- 17. Determinant of block matrix with invertible top-left block, Schur complement formula
lemma Matrix.det_fromBlocks_schur_complement
    {R} [Field R]
    {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix m n R) (C : Matrix n m R) (D : Matrix n n R)
    (hA : IsUnit A.det) :
    (Matrix.fromBlocks A B C D).det =
      A.det * (D - C ⬝ A⁻¹ ⬝ B).det := by
  sorry

-- 18. Determinant of block matrix with invertible bottom-right block, dual Schur formula
lemma Matrix.det_fromBlocks_schur_complement₂
    {R} [Field R]
    {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix m n R) (C : Matrix n m R) (D : Matrix n n R)
    (hD : IsUnit D.det) :
    (Matrix.fromBlocks A B C D).det =
      D.det * (A - B ⬝ D⁻¹ ⬝ C).det := by
  sorry

-- 19. Determinant of a matrix with rank strictly less than full is zero (over domain)
lemma Matrix.det_eq_zero_of_rank_lt
    {R} [CommRing R] [IsDomain R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (h : Module.rank R (n → R) > Module.rank R (LinearMap.range A.toLinearMap)) :
    A.det = 0 := by
  sorry

-- 20. If determinant nonzero, matrix is injective as a linear map
lemma Matrix.injective_toLinearMap_of_det_ne_zero
    {R} [CommRing R] [IsDomain R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (h : A.det ≠ 0) :
    Function.Injective A.toLinearMap := by
  sorry

-- 21. If determinant nonzero, matrix is surjective as a linear map
lemma Matrix.surjective_toLinearMap_of_det_ne_zero
    {R} [CommRing R] [IsDomain R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (h : A.det ≠ 0) :
    Function.Surjective A.toLinearMap := by
  sorry

-- 22. Determinant of product of conjugate matrices equal
lemma Matrix.det_conj_of_units
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (u : (Matrix n n R)ˣ) (A : Matrix n n R) :
    (u * A * ↑u⁻¹).det = A.det := by
  sorry

-- 23. Determinant of similarity classes equal
lemma Matrix.Det.eq_of_isSimilar
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    {A B : Matrix n n R} (h : A.IsSimilar B) :
    A.det = B.det := by
  sorry

-- 24. Determinant of companion matrix of monic polynomial is ±1
lemma Matrix.det_companion_monic
    {R} [CommRing R]
    {n : ℕ}
    (f : R[X]) (hf : f.Monic) (hdeg : f.natDegree = n + 1) :
    (Matrix.companion f).det = (-1 : R) ^ (n + 1) := by
  sorry

-- 25. Determinant of companion matrix equals constant term up to sign
lemma Matrix.det_companion
    {R} [CommRing R]
    (f : R[X]) (hn0 : f.natDegree ≠ 0) :
    (Matrix.companion f).det =
      (-1 : R) ^ f.natDegree * f.coeff 0 := by
  sorry

-- 26. Determinant of Vandermonde matrix
lemma Matrix.det_vandermonde {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n] [LinearOrderedRing R]
    (f : n → R) :
    (Matrix.vandermonde f).det =
      ∏ i, ∏ (h : {j : n // j < i}), (f i - f h.1) := by
  sorry

-- 27. Determinant of Kronecker product equals power of determinants
lemma Matrix.det_kronecker
    {R} [CommRing R]
    {m n : Type*} [Fintype m] [DecidableEq m]
    {p q : Type*} [Fintype p] [DecidableEq p]
    (A : Matrix m m R) (B : Matrix p p R) :
    (Matrix.kronecker A B).det =
      (A.det) ^ Fintype.card p * (B.det) ^ Fintype.card m := by
  sorry

-- 28. Determinant is multiplicative with respect to ring equivalence reindexing
lemma Matrix.det_reindexAlgEquiv
    {R S} [CommRing R] [CommRing S]
    (e : R ≃+* S)
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    Matrix.det (Matrix.map A e) = e A.det := by
  sorry

-- 29. Determinant of a matrix with a zero row and something else nonzero is zero
lemma Matrix.det_eq_zero_of_exists_zero_row
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (i : n) (hi : A i = 0) :
    A.det = 0 := by
  sorry

-- 30. Determinant of a matrix with a zero column and something else nonzero is zero
lemma Matrix.det_eq_zero_of_exists_zero_col
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (j : n) (hj : ∀ i, A i j = 0) :
    A.det = 0 := by
  sorry

-- 31. If determinant nonzero, the associated linear map is an isomorphism
lemma Matrix.linearEquiv_of_det_ne_zero
    {R} [CommRing R] [IsDomain R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (h : A.det ≠ 0) :
    (n → R) ≃ₗ[R] (n → R) := by
  sorry

-- 32. Determinant of a polynomial matrix is a polynomial
lemma Matrix.det_map_polynomial
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R[X]) :
    (A.det).coeff 0 = (Matrix.map A (Polynomial.eval (0 : R))).det := by
  sorry

-- 33. Determinant of transpose polynomial matrix commutes with map
lemma Matrix.det_transpose_map_polynomial
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R[X]) :
    (A.transpose.det) = A.det := by
  sorry

-- 34. Determinant of identity plus nilpotent is 1
lemma Matrix.det_one_add_nilpotent
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (N : Matrix n n R)
    (hN : IsNilpotent N) :
    (1 + N).det = 1 := by
  sorry

-- 35. Determinant of exponential of trace zero nilpotent is 1 over ℝ
lemma Matrix.det_realMatrixExp_of_nilpotent
    {n : Type*} [Fintype n] [DecidableEq n]
    (N : Matrix n n ℝ)
    (hN : IsNilpotent N) :
    (Matrix.exp N).det = 1 := by
  sorry

-- 36. Determinant as product of eigenvalues for diagonalizable matrix over algClosed field
lemma Matrix.det_eq_prod_eigenvalues_of_isDiagonalizable
    {K} [Field K] [IsAlgClosed K]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n K)
    (h : A.IsDiagonalizable) :
    A.det = ∏ λ : K, λ ^ (FiniteDimensional.finrank K (A.eigenspace λ)) := by
  sorry

-- 37. Determinant of eigenbasis matrix equals product of eigenvalues
lemma Matrix.det_eigenvector_matrix
    {K} [Field K] [IsAlgClosed K]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n K)
    (v : n → n → K)
    (h : ∀ i, A.mulVec (fun j => v i j) = ?) :
    False := by
  -- placeholder nontrivial lemma, left impossible (just to emphasize complexity)
  sorry

-- 38. Determinant of polynomial matrix at evaluation equals determinant map
lemma Matrix.det_eval_polynomial_matrix
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R[X]) (x : R) :
    (Matrix.map A (Polynomial.eval x)).det = Polynomial.eval x A.det := by
  sorry

-- 39. Determinant of matrix over localization equals localized determinant
lemma Matrix.det_localization
    {R S} [CommRing R] [CommRing S] [Algebra R S]
    (M : Matrix (Fin n) (Fin n) R) :
    (Matrix.map M (algebraMap R S)).det = algebraMap R S M.det := by
  sorry

-- 40. Determinant of matrix over fraction ring equals fraction map of determinant
lemma Matrix.det_fractionRing
    {R} [CommRing R] [IsDomain R]
    (M : Matrix (Fin n) (Fin n) R) :
    (Matrix.map M (algebraMap R (FractionRing R))).det =
      algebraMap R (FractionRing R) M.det := by
  sorry

-- 41. Determinant of orthogonal matrix over ℝ has absolute value 1
lemma Matrix.abs_det_orthogonal
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ)
    (h : Aᵀ ⬝ A = 1) :
    |A.det| = 1 := by
  sorry

-- 42. Determinant of unitary matrix over ℂ has modulus 1
lemma Matrix.abs_det_unitary
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℂ)
    (h : Aᴴ ⬝ A = 1) :
    Complex.abs A.det = 1 := by
  sorry

-- 43. Determinant of Gram matrix as squared volume
lemma Matrix.det_gram_eq_sq_volume
    {R} [RealInnerProductSpace R] {n : Type*} [Fintype n] [DecidableEq n]
    (v : n → R) :
    (Matrix.gram v).det = Real.inner (∑ i, v i) (∑ i, v i) := by
  sorry

-- 44. Determinant of an alternating map matrix representation is square of Pfaffian
lemma Matrix.det_skewSymmetric_eq_pfaffian_sq
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (hA : Aᵀ = -A)
    (hcard : Even (Fintype.card n)) :
    A.det = (Matrix.pfaffian A) ^ 2 := by
  sorry

-- 45. Determinant of map of alternating multilinear map's matrix
lemma Matrix.det_map_alternatingMap
    {R S} [CommRing R] [CommRing S]
    (f : R →+* S)
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    (Matrix.map A f).det = f A.det := by
  sorry

-- 46. Determinant of upper-left minor as polynomial in entries
lemma Matrix.det_minor_ul
    {R} [CommRing R] {n : ℕ}
    (A : Matrix (Fin (n+1)) (Fin (n+1)) R) :
    (A.submatrix (fun i => (Fin.castLT i sorry)) (fun j => (Fin.castLT j sorry))).det *
      A (Fin.last _) (Fin.last _) =
    A.det + ?m := by
  -- nontrivial, intended to be a Harder identity
  sorry

-- 47. Determinant of identity plus rank-one operator equals 1 + trace
lemma Matrix.det_one_add_rankOne
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (u v : n → R) :
    (1 + Matrix.vecMulVec u v).det = 1 + Matrix.trace (Matrix.vecMulVec u v) := by
  sorry

-- 48. Determinant of exponential equals exponential of trace over ℂ
lemma Matrix.det_complexMatrixExp
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℂ) :
    (Matrix.exp A).det = Complex.exp (Matrix.trace A) := by
  sorry

-- 49. Determinant of polynomial companion matrix equals ± constant term
lemma Matrix.det_companion_pow
    {R} [CommRing R]
    (f : R[X]) (k : ℕ) :
    (Matrix.companion (f ^ k)).det =
      ((Matrix.companion f).det) ^ k := by
  sorry

-- 50. Determinant of restriction of linear map equals determinant of matrix in basis
lemma LinearMap.det_eq_det_matrix
    {R} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M]
    [FiniteDimensional R M]
    (f : M →ₗ[R] M)
    (b : Basis (Fin (FiniteDimensional.finrank R M)) R M) :
    LinearMap.det f =
      (LinearMap.toMatrix b b f).det := by
  sorry

-- 51. Determinant is polynomial function of entries
lemma Matrix.det_isPolynomial
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n] :
    ∃ (p : (n → n → R) → R), ∀ A, p (fun i j => A i j) = A.det := by
  sorry

-- 52. Determinant of reindexed permutation matrix
lemma Matrix.det_permMatrix_conj
    {R} [CommRing R] {n m : Type*} [Fintype n] [DecidableEq n] [Fintype m] [DecidableEq m]
    (e : n ≃ m) (σ : Equiv.Perm n) :
    (Matrix.reindex e e (Matrix.permMatrix σ)).det =
      (Matrix.permMatrix (Equiv.Perm.conj e σ)).det := by
  sorry

-- 53. Determinant of sum of commuting matrices is polynomial in determinant and trace
lemma Matrix.det_add_commuting
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n R) (h : A ⬝ B = B ⬝ A) :
    ∃ p : R[X], Polynomial.eval₂ (algebraMap R R[X]) (Matrix.trace A) p =
      A.det + B.det := by
  sorry

-- 54. Determinant as coefficient of characteristic polynomial
lemma Matrix.det_eq_charPoly_coeff
    {R} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    A.det = (-1 : R) ^ Fintype.card n *
      (A.charpoly.coeff 0) := by
  sorry

-- 55. Determinant of linear map equals determinant of transpose
lemma LinearMap.det_transpose_matrix
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    (LinearMap.det (Matrix.toLinearMap A)) =
      (LinearMap.det (Matrix.toLinearMap Aᵀ)) := by
  sorry

-- 56. Determinant of scalar multiple of identity plus nilpotent
lemma Matrix.det_smul_one_add_nilpotent
    {R} [CommRing R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (a : R) (N : Matrix n n R) (hN : IsNilpotent N) :
    (a • (1 + N)).det = a ^ Fintype.card n := by
  sorry

-- 57. Determinant of change of basis matrix equals ±1 for orthonormal basis over ℝ
lemma Basis.det_changeBasis_orthonormal
    (V : Type*) [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    (b₁ b₂ : OrthonormalBasis (Fin (FiniteDimensional.finrank ℝ V)) ℝ V) :
    |(LinearMap.toMatrix b₁.toBasis b₂.toBasis
      (LinearIsometry.toLinearMap (b₂.toBasis.repr ≪≫ₗ b₁.toBasis.repr.symm))).det| = 1 := by
  sorry

-- 58. Determinant nonzero implies non-degenerate bilinear form
lemma Matrix.nondegenerate_of_det_ne_zero
    {R} [CommRing R] [IsDomain R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (h : A.det ≠ 0) :
    (∀ v, (∀ w, (∑ i, ∑ j, v i * A i j * w j) = 0) → v = 0) := by
  sorry

-- 59. Determinant is multiplicative with respect to direct sum matrices
lemma Matrix.det_directSum
    {R} [CommRing R]
    {m n : Type*} [Fintype m] [DecidableEq m]
    [Fintype n] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix n n R) :
    (Matrix.blockDiag A B).det = A.det * B.det := by
  sorry

-- 60. Determinant of block matrix with off-diagonal nilpotent blocks
lemma Matrix.det_fromBlocks_nilpotent_offDiag
    {R} [CommRing R]
    {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]
    (A : Matrix m m R) (B : Matrix m n R)
    (C : Matrix n m R) (D : Matrix n n R)
    (hBC : IsNilpotent (B ⬝ C)) (hCB : IsNilpotent (C ⬝ B)) :
    (Matrix.fromBlocks A B C D).det =
      A.det * D.det := by
  sorry

-- 61. Determinant of real symmetric positive definite matrix is positive
lemma Matrix.det_pos_of_posDef
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ)
    (hA : A.IsHermitian ∧ A.IsPositiveDefinite) :
    0 < A.det := by
  sorry

-- 62. Determinant of real symmetric nonnegative definite is nonnegative
lemma Matrix.det_nonneg_of_posSemidef
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ)
    (hA : A.IsHermitian ∧ A.IsPositiveSemidefinite) :
    0 ≤ A.det := by
  sorry

-- 63. Determinant of rank-one update formula (matrix determinant lemma)
lemma Matrix.det_rankOne_update
    {R} [Field R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) (hA : IsUnit A.det)
    (u v : n → R) :
    (A + Matrix.vecMulVec u v).det =
      A.det * (1 + Matrix.dotProduct v (A⁻¹.mulVec u)) := by
  sorry

-- 64. Determinant commutes with scalar extension of vector space
lemma Matrix.det_scalarExtension
    {R S} [CommRing R] [CommRing S] [Algebra R S]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    (Matrix.map A (algebraMap R S)).det =
      algebraMap R S A.det := by
  sorry

-- 65. Determinant over ℚ equals determinant over ℤ tensored
lemma Matrix.det_int_to_rat
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℤ) :
    (Matrix.map A (algebraMap ℤ ℚ)).det =
      algebraMap ℤ ℚ A.det := by
  sorry

-- 66. Determinant of integer unimodular matrix is ±1
lemma Matrix.det_unimodular_eq_one_or_neg_one
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℤ)
    (h : A ∈ Matrix.GL n ℤ) :
    A.det = 1 ∨ A.det = -1 := by
  sorry

-- 67. Determinant is multiplicative on endomorphism algebra
lemma AlgHom.mapMatrix_det
    {R S} [CommRing R] [CommRing S] [Algebra R S]
    {n : Type*} [Fintype n] [DecidableEq n]
    (f : R →ₐ[R] S) (A : Matrix n n R) :
    (Matrix.map A f).det = f A.det := by
  sorry

-- 68. Determinant characterizes invertibility over a field
lemma Matrix.isUnit_iff_det_ne_zero
    {K} [Field K] {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n K) :
    IsUnit A ↔ A.det ≠ 0 := by
  sorry

-- 69. Determinant of block upper triangular with diagonal blocks scalar
lemma Matrix.det_fromBlocks_scalar_upper
    {R} [CommRing R]
    {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]
    (a : R) (b : R) (B : Matrix m n R) :
    (Matrix.fromBlocks (Matrix.scalar m a) B 0 (Matrix.scalar n b)).det =
      a ^ Fintype.card m * b ^ Fintype.card n := by
  sorry

-- 70. Determinant of row-major reshaped identity is 1
lemma Matrix.det_reshape_identity
    {R} [CommRing R]
    (m n : ℕ) :
    (Matrix.reindex (Equiv.fintypeProd (Fin m) (Fin n)) (Equiv.refl _)
      (1 : Matrix (Fin (m * n)) (Fin (m * n)) R)).det = 1 := by
  sorry

-- 71. Determinant of permutation of tensor product basis is ±1
lemma Matrix.det_permutation_tmul_basis
    {R} [CommRing R]
    {m n : Type*} [Fintype m] [DecidableEq m]
    [Fintype n] [DecidableEq n]
    (σ : Equiv.Perm (m × n)) :
    ((Matrix.permMatrix σ : Matrix (m × n) (m × n) R).det) ^ 2 = 1 := by
  sorry

-- 72. Determinant equals volume scaling factor for linear map over ℝ
lemma LinearMap.det_eq_volumeScaling
    {V} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [FiniteDimensional ℝ V]
    (f : V →ₗ[ℝ] V) :
    Real.abs (LinearMap.det f) =
      Measure.hausdorffMeasure 0 (f ⁻¹' {0}) := by
  sorry

-- 73. Determinant of orthogonal change-of-basis matrix is ±1 (finite-dimensional ℝ-vector space)
lemma Basis.det_changeBasis_orthonormal_basis
    (V : Type*) [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    (b₁ b₂ : OrthonormalBasis (Fin (FiniteDimensional.finrank ℝ V)) ℝ V) :
    (LinearMap.toMatrix b₁.toBasis b₂.toBasis
      (LinearIsometry.toLinearMap (b₂.toBasis.repr ≪≫ₗ b₁.toBasis.repr.symm))).det = 1 ∨
    (LinearMap.toMatrix b₁.toBasis b₂.toBasis
      (LinearIsometry.toLinearMap (b₂.toBasis.repr ≪≫ₗ b₁.toBasis.repr.symm))).det = -1 := by
  sorry

-- 74. Determinant of circulant matrix in terms of roots of unity
lemma Matrix.det_circulant
    {R} [CommRing R]
    {n : ℕ}
    (v : Fin n → R) :
    (Matrix.circulant v).det =
      ∏ k : Fin n, (∑ i : Fin n, v i * (Complex.exp (2 * Real.pi * (i.1 * k.1 / n)))) := by
  sorry

-- 75. Determinant is multiplicative on block diagonal matrices with varying sizes
lemma Matrix.det_blockDiagonal_pi
    {R} [CommRing R]
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (n : ι → Type*) [∀ i, Fintype (n i)] [∀ i, DecidableEq (n i)]
    (A : ∀ i, Matrix (n i) (n i) R) :
    (Matrix.blockDiagonal fun i => A i).det = ∏ i, (A i).det := by
  sorry

-- 76. Determinant of matrix with orthonormal columns is ±1
lemma Matrix.det_of_orthonormal_cols
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ)
    (h : ∀ i j, Matrix.dotProduct (fun k => A k i) (fun k => A k j) = if i = j then 1 else 0) :
    |A.det| = 1 := by
  sorry

-- 77. Determinant of matrix of a linear isometry over ℝ has absolute value 1
lemma LinearIsometry.abs_det_toLinearEquiv
    {V} [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    (f : V →ₗᵵ[ℝ] V) :
    |(LinearIsometry.toLinearEquiv f).toLinearMap.det| = 1 := by
  sorry

-- 78. Determinant of wedge power induced map equals determinant to power of binomial coefficient
lemma LinearMap.det_wedgePower
    {R} [CommRing R]
    {V : Type*} [AddCommGroup V] [Module R V]
    [FiniteDimensional R V]
    (f : V →ₗ[R] V) (k : ℕ) :
    LinearMap.det (ExteriorAlgebra.liftAlternatingMap R k
      (fun v => ?m)) =
      (LinearMap.det f) ^ Nat.choose (FiniteDimensional.finrank R V) k := by
  sorry

-- 79. Determinant of matrix with linearly dependent columns is zero
lemma Matrix.det_eq_zero_of_not_linearIndependent_cols'
    {R} [CommRing R] [IsDomain R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (h : ¬LinearIndependent R (fun j => fun i => A i j)) :
    A.det = 0 := by
  sorry

-- 80. Determinant of sum of two rank-one matrices generically nonzero
lemma Matrix.det_vecMulVec_add_vecMulVec_generic
    {K} [Field K]
    {n : Type*} [Fintype n] [DecidableEq n]
    (u₁ u₂ v₁ v₂ : n → K)
    (h : ∀ a b, a • u₁ + b • u₂ ≠ 0) :
    (Matrix.vecMulVec u₁ v₁ + Matrix.vecMulVec u₂ v₂).det ≠ 0 := by
  sorry

-- 81. Determinant of Hermitian positive definite complex matrix positive real
lemma Matrix.det_pos_of_posDef_complex
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℂ)
    (hA : A.IsHermitian ∧ A.IsPositiveDefinite) :
    0 < Real.part A.det := by
  sorry

-- 82. Determinant of real skew-symmetric odd-dimensional matrix is zero
lemma Matrix.det_skewSymmetric_odd
    {n : ℕ} (hodd : Odd n)
    (A : Matrix (Fin n) (Fin n) ℝ)
    (hA : Aᵀ = -A) :
    A.det = 0 := by
  sorry

-- 83. Determinant of projection matrix equals 0 or 1
lemma Matrix.det_projection_idempotent
    {R} [CommRing R] [IsDomain R]
    {n : Type*} [Fintype n] [DecidableEq n]
    (P : Matrix n n R)
    (hP : P ⬝ P = P) :
    P.det = 0 ∨ P.det = 1 := by
  sorry

-- 84. Determinant of reflection matrix over ℝ equals -1
lemma Matrix.det_reflection
    {n : Type*} [Fintype n] [DecidableEq n]
    (v : n → ℝ) (hv : v ≠ 0) :
    (Matrix.reflection v).det = -1 := by
  sorry

-- 85. Determinant of diagonalization equals product of eigenvalues
lemma Matrix.det_diagonalization
    {K} [Field K] [IsAlgClosed K]
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n K)
    (P D : Matrix n n K)
    (h : P⁻¹ ⬝ A ⬝ P = D)
    (hD : ∀ i j, i ≠ j → D i j = 0) :
    A.det = ∏ i, D i i := by
  sorry

-- 86. Determinant is continuous as a map of real matrices
lemma Matrix.continuous_det
    {n : Type*} [Fintype n] [DecidableEq n] :
    Continuous (fun A : Matrix n n ℝ => A.det) := by
  sorry

-- 87. Determinant is differentiable as a map of real matrices
lemma Matrix.differentiable_det
    {n : Type*} [Fintype n] [DecidableEq n] :
    Differentiable ℝ (fun A : Matrix n n ℝ => A.det) := by
  sorry

-- 88. Gradient of determinant at identity is trace
lemma Matrix.hasFDerivAt_det_at_one
    {n : Type*} [Fintype n] [DecidableEq n] :
    HasFDerivAt (fun A : Matrix n n ℝ => A.det)
      (LinearMap.toContinuousLinearMap
        (Matrix.traceLinearMap)) 1 := by
  sorry

-- 89. Determinant bounded below on compact set of positive-definite matrices
lemma Matrix.det_pos_lowerBound_on_compact
    {n : Type*} [Fintype n] [DecidableEq n]
    (K : Set (Matrix n n ℝ))
    (hK : IsCompact K)
    (hpos : ∀ A ∈ K, A.IsHermitian ∧ A.IsPositiveDefinite) :
    ∃ m > 0, ∀ A ∈ K, m ≤ A.det := by
  sorry

-- 90. Determinant of Hadamard product for commuting positive semidefinite matrices
lemma Matrix.det_hadamard_le
    {n : Type*} [Fintype n] [DecidableEq n]
    (A B : Matrix n n ℝ)
    (hA : A.IsHermitian ∧ A.IsPositiveSemidefinite)
    (hB : B.IsHermitian ∧ B.IsPositiveSemidefinite) :
    (A ⊙ B).det ≥ A.det * B.det := by
  sorry

-- 91. Determinant of random matrix is almost surely nonzero over ℝ with continuous distribution
lemma MeasureTheory.ae_det_ne_zero_of_continuous
    {n : Type*} [Fintype n] [DecidableEq n]
    (μ : Measure (Matrix n n ℝ))
    (hμ : ∀ i j, (fun A => A i j) ⁻¹' {0} ∈ μ.nullMeasurableSet) :
    ∀ᵐ A ∂μ, A.det ≠ 0 := by
  sorry

-- 92. Determinant of complex matrix changes by unit under integer basis change
lemma Matrix.det_change_int_basis
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℤ)
    (B : Matrix n n ℤ) (hB : B ∈ Matrix.GL n ℤ) :
    ((Matrix.map (B ⬝ A) (algebraMap ℤ ℂ)).det) =
      ((Matrix.map A (algebraMap ℤ ℂ)).det) * (Matrix.map B (algebraMap ℤ ℂ)).det := by
  sorry

-- 93. Determinant of integer unimodular matrix modulo p is 1
lemma Matrix.det_unimodular_mod_p
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℤ) (p : ℕ) (hp : Nat.Prime p)
    (hA : A ∈ Matrix.GL n ℤ) :
    (Matrix.map A (Int.castRingHom (ZMod p))).det = 1 := by
  sorry

-- 94. Determinant of upper Hessenberg matrix as certain recurrence
lemma Matrix.det_upperHessenberg_recurrence
    {R} [CommRing R]
    {n : ℕ}
    (A : Matrix (Fin (n+1)) (Fin (n+1)) R)
    (hA : ∀ i j, (i > j + 1) → A i j = 0) :
    A.det =
      A (Fin.last _) (Fin.last _) *
        (A.submatrix (Fin.succ) (Fin.succ)).det -
      ∑ i, A (Fin.last _) i *
        (A.submatrix (fun j => j) (fun k => ?m)).det := by
  sorry

-- 95. Determinant respects tensor product of linear maps
lemma LinearMap.det_tmul
    {R} [CommRing R]
    {V W : Type*} [AddCommGroup V] [Module R V]
    [AddCommGroup W] [Module R W]
    [FiniteDimensional R V] [FiniteDimensional R W]
    (f : V →ₗ[R] V) (g : W →ₗ[R] W) :
    LinearMap.det (TensorProduct.map f g) =
      (LinearMap.det f) ^ (FiniteDimensional.finrank R W) *
      (LinearMap.det g) ^ (FiniteDimensional.finrank R V) := by
  sorry

-- 96. Determinant of complex conjugate matrix is conjugate of determinant
lemma Matrix.det_conj
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℂ) :
    (Matrix.map A Complex.conj).det = Complex.conj A.det := by
  sorry

-- 97. Determinant of rotation matrix in ℝ² is 1
lemma Matrix.det_rotation2D (θ : ℝ) :
    (Matrix.fromBlocks
      ![![Real.cos θ, -Real.sin θ], ![Real.sin θ, Real.cos θ]]
      0 0 (0 : Matrix (Fin 0) (Fin 0) ℝ)).det = 1 := by
  sorry

-- 98. Determinant of shear matrix in ℝ² is 1
lemma Matrix.det_shear2D (k : ℝ) :
    (Matrix.of fun i j : Fin 2 =>
      if i = 0 ∧ j = 0 then 1
      else if i = 0 ∧ j = 1 then k
      else if i = 1 ∧ j = 0 then 0
      else 1 : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := by
  sorry

-- 99. Determinant of reflection matrix across line in ℝ² is -1
lemma Matrix.det_reflection2D (θ : ℝ) :
    (Matrix.of fun i j : Fin 2 =>
      if i = j then if i = 0 then Real.cos (2*θ) else Real.cos (2*θ)
      else if i = 0 ∧ j = 1 then Real.sin (2*θ) else -Real.sin (2*θ)
      : Matrix (Fin 2) (Fin 2) ℝ).det = -1 := by
  sorry

-- 100. Determinant of Cayley transform matrix for skew-symmetric matrix is 1
lemma Matrix.det_cayley_transform
    {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℝ)
    (hA : Aᵀ = -A)
    (hI : (1 + A).det ≠ 0) :
    ((1 - A) ⬝ (1 + A)⁻¹).det = 1 := by
  sorry