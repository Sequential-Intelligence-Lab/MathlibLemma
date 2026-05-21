import Mathlib

lemma Matrix.rank_add_le_max_rank {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    (A + B).rank ≤ max A.rank B.rank := by
  sorry

lemma Matrix.rank_add_le_rank_add_rank {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    (A + B).rank ≤ A.rank + B.rank := by
  sorry

lemma Matrix.rank_add_eq_rank_of_disjoint_ranges {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R)
    (h : LinearMap.range A.mulVecLin ⊓ LinearMap.range B.mulVecLin = ⊥) :
    (A + B).rank = A.rank + B.rank := by
  sorry

lemma Matrix.rank_add_rank_le_rank_add_card {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    A.rank + B.rank ≤ (A + B).rank + Fintype.card n := by
  sorry

lemma Matrix.rank_add_le_card_width {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    (A + B).rank ≤ Fintype.card n := by
  sorry

lemma Matrix.rank_smul_le {R m n} [CommRing R] [Fintype n]
    (r : R) (A : Matrix m n R) :
    (r • A).rank ≤ A.rank := by
  sorry

lemma Matrix.rank_smul_eq_of_isUnit {R m n} [CommRing R] [Fintype n]
    {r : R} (hr : IsUnit r) (A : Matrix m n R) :
    (r • A).rank = A.rank := by
  sorry

lemma Matrix.rank_smul_eq_zero_iff {R m n} [Domain R] [Fintype n]
    {r : R} (A : Matrix m n R) :
    (r • A).rank = 0 ↔ r = 0 ∨ A.rank = 0 := by
  sorry

lemma Matrix.rank_neg_eq {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) :
    (-A).rank = A.rank := by
  sorry

lemma Matrix.rank_sub_le_max_rank {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    (A - B).rank ≤ max A.rank B.rank := by
  sorry

lemma Matrix.rank_sub_le_rank_add_rank {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    (A - B).rank ≤ A.rank + B.rank := by
  sorry

lemma Matrix.rank_eq_zero_iff {R m n} [CommRing R] [Fintype n]
    [Nontrivial R] (A : Matrix m n R) :
    A.rank = 0 ↔ A = 0 := by
  sorry

lemma Matrix.rank_pos_iff_ne_zero {R m n} [CommRing R] [Fintype n]
    [Nontrivial R] (A : Matrix m n R) :
    0 < A.rank ↔ A ≠ 0 := by
  sorry

lemma Matrix.rank_eq_card_width_iff_injective_mulVec {R m n} [CommRing R]
    [Fintype n] [Nontrivial R] (A : Matrix m n R) :
    A.rank = Fintype.card n ↔ Function.Injective A.mulVec := by
  sorry

lemma Matrix.rank_eq_card_height_iff_surjective_mulVec {R m n} [CommRing R]
    [Fintype m] [Nontrivial R] (A : Matrix m n R) :
    A.rank = Fintype.card m ↔ Function.Surjective A.mulVec := by
  sorry

lemma Matrix.rank_eq_min_card_iff_bijective {R m n} [CommRing R]
    [Fintype m] [Fintype n] [Nontrivial R] (A : Matrix m n R) :
    A.rank = min (Fintype.card m) (Fintype.card n) →
    Function.Bijective A.mulVec := by
  sorry

lemma Matrix.rank_congr_right {R m n o} [CommRing R] [Fintype n] [Fintype o]
    (A : Matrix m n R) (e : n ≃ o) :
    (A.submatrix id e).rank = A.rank := by
  sorry

lemma Matrix.rank_congr_left {R m n o} [CommRing R] [Fintype m] [Fintype o]
    (A : Matrix m n R) (e : o ≃ m) :
    (A.submatrix e id).rank = A.rank := by
  sorry

lemma Matrix.rank_eq_rank_of_mul_left_invertible {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A : Matrix m n R) (P : Matrix m m R) (hP : IsUnit P.det) :
    (P * A).rank = A.rank := by
  sorry

lemma Matrix.rank_eq_rank_of_mul_right_invertible {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A : Matrix m n R) (Q : Matrix n n R) (hQ : IsUnit Q.det) :
    (A * Q).rank = A.rank := by
  sorry

lemma Matrix.rank_mul_eq_rank_of_full_rank_left {R m n o} [Field R]
    [Fintype m] [Fintype n] [Fintype o]
    (A : Matrix m n R) (B : Matrix n o R)
    (hA : A.rank = Fintype.card n) :
    (A * B).rank = B.rank := by
  sorry

lemma Matrix.rank_mul_eq_rank_of_full_rank_right {R m n o} [Field R]
    [Fintype m] [Fintype n] [Fintype o]
    (A : Matrix m n R) (B : Matrix n o R)
    (hB : B.rank = Fintype.card n) :
    (A * B).rank = A.rank := by
  sorry

lemma Matrix.rank_mul_eq_rank_of_eq_card_width {R m n o} [Field R]
    [Fintype n] (A : Matrix m n R) (B : Matrix n o R)
    (hA : A.rank = Fintype.card n) :
    (A * B).rank = B.rank := by
  sorry

lemma Matrix.rank_mul_eq_rank_of_eq_card_height {R m n o} [Field R]
    [Fintype n] (A : Matrix m n R) (B : Matrix n o R)
    (hB : B.rank = Fintype.card n) :
    (A * B).rank = A.rank := by
  sorry

lemma Matrix.rank_blockDiagonal {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A : Matrix m m R) (B : Matrix n n R) :
    (Matrix.blockDiagonal A B).rank = A.rank + B.rank := by
  sorry

lemma Matrix.rank_blockDiagonal_finset {R ι} [CommRing R] [Finite ι]
    (m : ι → Type*) [∀ i, Fintype (m i)]
    (A : ∀ i, Matrix (m i) (m i) R) :
    (Matrix.blockDiagonal' A).rank =
      (Finset.univ.image fun i : ι => (A i).rank).sum := by
  sorry

lemma Matrix.rank_kroneckerMul {R m n m' n'} [Field R]
    [Fintype m] [Fintype n] [Fintype m'] [Fintype n']
    (A : Matrix m n R) (B : Matrix m' n' R) :
    (Matrix.kronecker A B).rank = A.rank * B.rank := by
  sorry

lemma Matrix.rank_transpose_mul_self_eq_rank [Field R] [Fintype m]
    (A : Matrix m n R) :
    (Aᵀ * A).rank = A.rank := by
  sorry

lemma Matrix.rank_eq_rank_transpose {R m n} [Field R] [Fintype m]
    (A : Matrix m n R) :
    A.rank = Aᵀ.rank := by
  sorry

lemma Matrix.rank_eq_rank_conjTranspose {R m n} [IsROrC R] [Fintype m]
    (A : Matrix m n R) :
    A.rank = Aᴴ.rank := by
  sorry

lemma Matrix.rank_conjTranspose_mul_self_eq_rank {R m n} [IsROrC R] [Fintype m]
    (A : Matrix m n R) :
    (Aᴴ * A).rank = A.rank := by
  sorry

lemma Matrix.rank_row_eq_rank_col {R m n} [Field R] [Finite m]
    (A : Matrix m n R) :
    finrank R (Submodule.span R (Set.range A.row)) =
    finrank R (Submodule.span R (Set.range A.col)) := by
  sorry

lemma Matrix.rank_range_mulVecLin_eq_rank {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) :
    finrank R (LinearMap.range A.mulVecLin) = A.rank := by
  sorry

lemma Matrix.rank_mulVecLin_le_rank_of_submodule {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (p : Submodule R (n → R)) :
    finrank R (LinearMap.range (A.mulVecLin.comp p.subtypeL)) ≤ A.rank := by
  sorry

lemma Matrix.rank_map_subtype_le {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (p : Subtype (fun i : m => True)) :
    (A.submatrix (fun i => p i) id).rank ≤ A.rank := by
  sorry

lemma Matrix.rank_colSubtype_le {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (s : Set n) [Fintype s] :
    (A.submatrix id (fun j : s => j.1)).rank ≤ A.rank := by
  sorry

lemma Matrix.rank_rowSubtype_le {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (s : Set m) [Fintype s] :
    (A.submatrix (fun i : s => i.1) id).rank ≤ A.rank := by
  sorry

lemma Matrix.rank_eq_finrank_span_cols_iff {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (U : Submodule R (m → R)) :
    (A.rank = finrank R U) ↔
      (Submodule.span R (Set.range A.col) = U) := by
  sorry

lemma Matrix.rank_le_finrank_submodule_cols {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (U : Submodule R (m → R))
    (hU : Submodule.span R (Set.range A.col) ≤ U) :
    A.rank ≤ finrank R U := by
  sorry

lemma Matrix.rank_cols_le_card_cols {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) :
    A.rank ≤ Fintype.card n := by
  sorry

lemma Matrix.rank_rows_le_card_rows {R m n} [CommRing R] [Fintype m]
    (A : Matrix m n R) :
    A.rank ≤ Fintype.card m := by
  sorry

lemma Matrix.rank_eq_card_nonzero_cols {R m n} [Field R] [Fintype n]
    (A : Matrix m n R)
    (hdep : ∀ j, A.col j ≠ 0) :
    A.rank = Fintype.card n := by
  sorry

lemma Matrix.rank_eq_card_nonzero_rows {R m n} [Field R] [Fintype m]
    (A : Matrix m n R)
    (hdep : ∀ i, A.row i ≠ 0) :
    A.rank = Fintype.card m := by
  sorry

lemma Matrix.rank_diag_eq_number_nonzero_diag {R m} [Field R] [DecidableEq m] [Fintype m]
    (d : m → R) :
    (Matrix.diagonal d).rank = Fintype.card {i // d i ≠ 0} := by
  sorry

lemma Matrix.rank_upperTriangular_le_card_nonzero_diag
    {R n} [Field R] [DecidableEq n] [Fintype n]
    (A : Matrix n n R)
    (h : ∀ i j, i < j → A i j = 0) :
    A.rank ≤ Fintype.card {i // A i i ≠ 0} := by
  sorry

lemma Matrix.rank_lowerTriangular_le_card_nonzero_diag
    {R n} [Field R] [DecidableEq n] [Fintype n]
    (A : Matrix n n R)
    (h : ∀ i j, j < i → A i j = 0) :
    A.rank ≤ Fintype.card {i // A i i ≠ 0} := by
  sorry

lemma Matrix.rank_eq_card_pivot_positions {R m n} [Field R] [Fintype m] [Fintype n]
    (A : Matrix m n R) :
    ∃ P : Matrix m m R, ∃ Q : Matrix n n R,
      IsUnit P.det ∧ IsUnit Q.det ∧
      (P * A * Q).rank =
        Fintype.card {ij : m × n // (P * A * Q) ij.1 ij.2 ≠ 0 ∧
                                    ∀ j < ij.2, (P * A * Q) ij.1 j = 0} := by
  sorry

lemma Matrix.rank_add_rank_le_rank_stack_vertical
    {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A B : Matrix m n R) :
    A.rank + B.rank ≤
      (Matrix.fromBlocks A B 0 0).rank := by
  sorry

lemma Matrix.rank_stack_vertical_le_add_rank
    {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A B : Matrix m n R) :
    (Matrix.fromBlocks A B 0 0).rank ≤ A.rank + B.rank := by
  sorry

lemma Matrix.rank_stack_horizontal_le_add_rank
    {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A B : Matrix m n R) :
    (Matrix.fromBlocks A 0 B 0).rank ≤ A.rank + B.rank := by
  sorry

lemma Matrix.rank_stack_horizontal_ge_max_rank
    {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A B : Matrix m n R) :
    max A.rank B.rank ≤ (Matrix.fromBlocks A 0 B 0).rank := by
  sorry

lemma Matrix.rank_fromBlocks_le_sum
    {R m m' n n'} [CommRing R]
    [Fintype m] [Fintype m'] [Fintype n] [Fintype n']
    (A : Matrix m n R) (B : Matrix m n' R)
    (C : Matrix m' n R) (D : Matrix m' n' R) :
    (Matrix.fromBlocks A B C D).rank ≤
      A.rank + B.rank + C.rank + D.rank := by
  sorry

lemma Matrix.rank_eq_rank_iff_range_eq_range
    {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    A.rank = B.rank →
    LinearMap.range A.mulVecLin = LinearMap.range B.mulVecLin := by
  sorry

lemma Matrix.rank_le_rank_iff_range_le_range
    {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    A.rank ≤ B.rank →
    LinearMap.range A.mulVecLin ≤ LinearMap.range B.mulVecLin := by
  sorry

lemma Matrix.rank_le_rank_iff_cols_span_le
    {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    A.rank ≤ B.rank →
    Submodule.span R (Set.range A.col) ≤
      Submodule.span R (Set.range B.col) := by
  sorry

lemma Matrix.rank_le_rank_iff_rows_span_le
    {R m n} [Field R] [Finite m]
    (A B : Matrix m n R) :
    A.rank ≤ B.rank →
    Submodule.span R (Set.range A.row) ≤
      Submodule.span R (Set.range B.row) := by
  sorry

lemma Matrix.rank_eq_rank_iff_cols_span_eq
    {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R) :
    A.rank = B.rank →
    Submodule.span R (Set.range A.col) =
      Submodule.span R (Set.range B.col) := by
  sorry

lemma Matrix.rank_eq_rank_iff_rows_span_eq
    {R m n} [Field R] [Finite m]
    (A B : Matrix m n R) :
    A.rank = B.rank →
    Submodule.span R (Set.range A.row) =
      Submodule.span R (Set.range B.row) := by
  sorry

lemma Matrix.rank_cswap_eq {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (i j) :
    (Matrix.cswapRow i j A).rank = A.rank := by
  sorry

lemma Matrix.rank_rswap_eq {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (i j) :
    (Matrix.swapRow A i j).rank = A.rank := by
  sorry

lemma Matrix.rank_cmul_eq_of_isUnit {R m n} [CommRing R] [Fintype n]
    {i : m} {r : R} (hr : IsUnit r) (A : Matrix m n R) :
    (Matrix.cmul i r A).rank = A.rank := by
  sorry

lemma Matrix.rank_rmul_eq_of_isUnit {R m n} [CommRing R] [Fintype n]
    {j : n} {r : R} (hr : IsUnit r) (A : Matrix m n R) :
    (Matrix.rmul A j r).rank = A.rank := by
  sorry

lemma Matrix.rank_cadd_eq {R m n} [CommRing R] [Fintype n]
    {i j : m} {r : R} (A : Matrix m n R) :
    (Matrix.cadd i j r A).rank = A.rank := by
  sorry

lemma Matrix.rank_radd_eq {R m n} [CommRing R] [Fintype n]
    {i j : n} {r : R} (A : Matrix m n R) :
    (Matrix.radd A i j r).rank = A.rank := by
  sorry

lemma Matrix.rank_eq_rank_of_rowEquiv {R m n} [CommRing R]
    [Fintype m] [Fintype n]
    (A B : Matrix m n R)
    (h : Matrix.rowEquiv A B) :
    A.rank = B.rank := by
  sorry

lemma Matrix.rank_eq_rank_of_colEquiv {R m n} [CommRing R]
    [Fintype m] [Fintype n]
    (A B : Matrix m n R)
    (h : Matrix.colEquiv A B) :
    A.rank = B.rank := by
  sorry

lemma Matrix.rank_toLin' {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A : Matrix m n R) :
    (Matrix.toLin' A).rank = A.rank := by
  sorry

lemma Matrix.rank_toLinear {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A : Matrix m n R) :
    (Matrix.toLinear A).rank = A.rank := by
  sorry

lemma Matrix.rank_eq_card_basisImage {R m n M} [CommRing R]
    [AddCommGroup M] [Module R M] [Fintype n]
    (v : Basis n R M) (A : Matrix m n R) :
    A.rank =
      Fintype.card {i // (Matrix.toLin v (Pi.basisFun R m) A) (v i) ≠ 0} := by
  sorry

lemma Matrix.rank_comp_linearMap_le {R m n M} [CommRing R] [Fintype n]
    [AddCommGroup M] [Module R M]
    (A : Matrix m n R) (f : (m → R) →ₗ[R] M) :
    (Matrix.toLinear A).rank ≤ f.rank := by
  sorry

lemma Matrix.rank_comp_linearMap_right_le {R m n M} [CommRing R] [Fintype n]
    [AddCommGroup M] [Module R M]
    (A : Matrix m n R) (f : M →ₗ[R] (n → R)) :
    (Matrix.toLinear A).rank ≤ f.rank := by
  sorry

lemma Matrix.rank_le_card_nonzero_cols {R m n} [Field R] [Fintype n]
    (A : Matrix m n R) :
    A.rank ≤ Fintype.card {j // A.col j ≠ 0} := by
  sorry

lemma Matrix.rank_le_card_nonzero_rows {R m n} [Field R] [Fintype m]
    (A : Matrix m n R) :
    A.rank ≤ Fintype.card {i // A.row i ≠ 0} := by
  sorry

lemma Matrix.rank_eq_rank_of_eq_span_cols {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R)
    (h : Submodule.span R (Set.range A.col) =
         Submodule.span R (Set.range B.col)) :
    A.rank = B.rank := by
  sorry

lemma Matrix.rank_eq_rank_of_eq_span_rows {R m n} [Field R] [Finite m]
    (A B : Matrix m n R)
    (h : Submodule.span R (Set.range A.row) =
         Submodule.span R (Set.range B.row)) :
    A.rank = B.rank := by
  sorry

lemma Matrix.rank_le_rank_of_span_cols_le
    {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R)
    (h : Submodule.span R (Set.range A.col) ≤
         Submodule.span R (Set.range B.col)) :
    A.rank ≤ B.rank := by
  sorry

lemma Matrix.rank_le_rank_of_span_rows_le
    {R m n} [Field R] [Finite m]
    (A B : Matrix m n R)
    (h : Submodule.span R (Set.range A.row) ≤
         Submodule.span R (Set.range B.row)) :
    A.rank ≤ B.rank := by
  sorry

lemma Matrix.rank_comap_subtype_le
    {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (s : Set (m → R)) :
    finrank R (Submodule.comap A.mulVecLin (Submodule.span R s)) ≤ A.rank := by
  sorry

lemma Matrix.rank_image_le
    {R m n} [CommRing R] [Fintype n]
    (A : Matrix m n R) (s : Set (n → R)) :
    finrank R (Submodule.span R (A.mulVec '' s)) ≤ A.rank := by
  sorry

lemma Matrix.rank_rowMatrix
    {R m n} [CommRing R] [Fintype n]
    (v : m → (n → R)) :
    (Matrix.of fun i j => v i j).rank ≤
      finrank R (Submodule.span R (Set.range v)) := by
  sorry

lemma Matrix.rank_eq_rank_of_vecMul_eq
    {R m n} [CommRing R] [Fintype n]
    (A B : Matrix m n R)
    (h : ∀ v, A.mulVec v = B.mulVec v) :
    A.rank = B.rank := by
  sorry

lemma Matrix.rank_le_rank_add_rank_mul
    {R m n o} [CommRing R] [Fintype n] [Fintype o]
    (A : Matrix m n R) (B : Matrix n o R) :
    (A * B).rank ≤ A.rank + B.rank := by
  sorry

lemma Matrix.rank_symm_eq_rank
    {R n} [Field R] [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (h : Aᵀ = A) :
    A.rank = Aᵀ.rank := by
  sorry

lemma Matrix.rank_antisymm_eq_rank
    {R n} [Field R] [Fintype n] [DecidableEq n]
    (A : Matrix n n R)
    (h : Aᵀ = -A) :
    A.rank = Aᵀ.rank := by
  sorry

lemma Matrix.rank_toLinear_comp_toLinear
    {R m n o} [CommRing R] [Fintype m] [Fintype n] [Fintype o]
    (A : Matrix m n R) (B : Matrix n o R) :
    (Matrix.toLinear (A * B)).rank ≤
      (Matrix.toLinear A).rank := by
  sorry

lemma Matrix.rank_add_rank_le_card_height_add_card_width
    {R m n} [CommRing R] [Fintype m] [Fintype n]
    (A : Matrix m n R) :
    A.rank + A.rank ≤ Fintype.card m + Fintype.card n := by
  sorry

lemma Matrix.rank_tr {R n} [Field R] [Fintype n] [DecidableEq n]
    (A : Matrix n n R) :
    A.rank ≤ Fintype.card n := by
  sorry