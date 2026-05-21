import Mathlib

lemma dotProduct_eq_zero_of_forall_ne [Fintype m] [NonUnitalNonAssocSemiring α]
    (v w : m → α) (h : ∀ i, v i = 0 ∨ w i = 0) :
    v ⬝ᵥ w = 0 := by
  sorry

lemma dotProduct_eq_sum_mul [Fintype m] [NonUnitalNonAssocSemiring α]
    (v w : m → α) :
    v ⬝ᵥ w = ∑ i, v i * w i := by
  sorry

lemma dotProduct_fin_two [NonUnitalNonAssocSemiring α] (v w : Fin 2 → α) :
    v ⬝ᵥ w = v 0 * w 0 + v 1 * w 1 := by
  sorry

lemma dotProduct_fin_one [NonUnitalNonAssocSemiring α] (v w : Fin 1 → α) :
    v ⬝ᵥ w = v 0 * w 0 := by
  sorry

lemma dotProduct_update_eq [Fintype m] [DecidableEq m] [NonUnitalNonAssocSemiring α]
    (v w : m → α) (i : m) (a : α) :
    (Function.update v i a) ⬝ᵥ w
      = v ⬝ᵥ w + (a - v i) * w i := by
  sorry

lemma dotProduct_update_eq_right [Fintype m] [DecidableEq m] [NonUnitalNonAssocSemiring α]
    (v w : m → α) (i : m) (a : α) :
    v ⬝ᵥ (Function.update w i a)
      = v ⬝ᵥ w + v i * (a - w i) := by
  sorry

lemma dotProduct_eq_zero_of_support_disjoint [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (v w : m → α)
    (hv : ∀ i ∉ (Finset.univ.filter fun j => v j ≠ 0), v i = 0)
    (hw : ∀ i ∉ (Finset.univ.filter fun j => w j ≠ 0), w i = 0)
    (hdisj :
      Disjoint
        (Finset.univ.filter fun j => v j ≠ 0)
        (Finset.univ.filter fun j => w j ≠ 0)) :
    v ⬝ᵥ w = 0 := by
  sorry

lemma dotProduct_eq_zero_of_disjoint_support [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (v w : m → α)
    (hdisj :
      (Finset.univ.filter fun j => v j ≠ 0) ∩
      (Finset.univ.filter fun j => w j ≠ 0) = ∅) :
    v ⬝ᵥ w = 0 := by
  sorry

lemma dotProduct_mul_left [Fintype m] [Semiring α]
    (a : α) (v w : m → α) :
    (fun i => a * v i) ⬝ᵥ w = a * (v ⬝ᵥ w) := by
  sorry

lemma dotProduct_mul_right [Fintype m] [Semiring α]
    (a : α) (v w : m → α) :
    v ⬝ᵥ (fun i => a * w i) = a * (v ⬝ᵥ w) := by
  sorry

lemma dotProduct_smul_left' [Fintype m] [Semiring α]
    (a : α) (v w : m → α) :
    (fun i => a • v i) ⬝ᵥ w = a • (v ⬝ᵥ w) := by
  sorry

lemma dotProduct_smul_right' [Fintype m] [Semiring α]
    (a : α) (v w : m → α) :
    v ⬝ᵥ (fun i => a • w i) = a • (v ⬝ᵥ w) := by
  sorry

lemma dotProduct_congr [Fintype m] [NonUnitalNonAssocSemiring α]
    {v v' w w' : m → α}
    (hv : ∀ i, v i = v' i) (hw : ∀ i, w i = w' i) :
    v ⬝ᵥ w = v' ⬝ᵥ w' := by
  sorry

lemma dotProduct_congr_left [Fintype m] [NonUnitalNonAssocSemiring α]
    {v v' w : m → α}
    (hv : ∀ i, v i = v' i) :
    v ⬝ᵥ w = v' ⬝ᵥ w := by
  sorry

lemma dotProduct_congr_right [Fintype m] [NonUnitalNonAssocSemiring α]
    {v w w' : m → α}
    (hw : ∀ i, w i = w' i) :
    v ⬝ᵥ w = v ⬝ᵥ w' := by
  sorry

lemma dotProduct_eq_of_sub_eq_zero [Fintype m] [NonUnitalNonAssocRing α]
    (v w : m → α) (h : v - w = 0) :
    v ⬝ᵥ v = v ⬝ᵥ w := by
  sorry

lemma dotProduct_pair [NonUnitalNonAssocSemiring α]
    (v w : Fin 2 → α) :
    v ⬝ᵥ w = v ⟨0, by decide⟩ * w ⟨0, by decide⟩
      + v ⟨1, by decide⟩ * w ⟨1, by decide⟩ := by
  sorry

lemma dotProduct_nonneg [Fintype m] [LinearOrderedRing α]
    (v w : m → α)
    (hv : ∀ i, 0 ≤ v i) (hw : ∀ i, 0 ≤ w i) :
    0 ≤ v ⬝ᵥ w := by
  sorry

lemma dotProduct_eq_zero_iff_of_nonneg [Fintype m] [LinearOrderedRing α]
    (v w : m → α)
    (hv : ∀ i, 0 ≤ v i) (hw : ∀ i, 0 ≤ w i) :
    v ⬝ᵥ w = 0 ↔ ∀ i, v i = 0 ∨ w i = 0 := by
  sorry

lemma dotProduct_indicator [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (s : Finset m) (v w : m → α) :
    (fun i => s.indicator v i) ⬝ᵥ w
      = ∑ i in s, v i * w i := by
  sorry

lemma dotProduct_indicator_indicator [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (s : Finset m) (v w : m → α) :
    (fun i => s.indicator v i) ⬝ᵥ (fun i => s.indicator w i)
      = ∑ i in s, v i * w i := by
  sorry

lemma dotProduct_restrict [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (s : Finset m) (v w : m → α) :
    (fun i => if i ∈ s then v i else 0) ⬝ᵥ
      (fun i => if i ∈ s then w i else 0)
      = ∑ i in s, v i * w i := by
  sorry

lemma dotProduct_ite_support [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (v w : m → α) :
    v ⬝ᵥ w =
      ∑ i in (Finset.univ.filter fun i => v i ≠ 0 ∧ w i ≠ 0), v i * w i := by
  sorry

lemma dotProduct_apply_basis_fun [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (i : m) (v : m → α) :
    (Pi.single i 1 : m → α) ⬝ᵥ v = v i := by
  sorry

lemma dotProduct_basis_fun_apply [Fintype m] [DecidableEq m]
    [NonUnitalNonAssocSemiring α]
    (i : m) (v : m → α) :
    v ⬝ᵥ (Pi.single i 1 : m → α) = v i := by
  sorry

lemma dotProduct_stdBasis [Fintype m] [DecidableEq m] [NonAssocSemiring α]
    (i j : m) :
    (Pi.single i 1 : m → α) ⬝ᵥ (Pi.single j 1 : m → α)
      = if i = j then 1 else 0 := by
  sorry

lemma dotProduct_self_nonneg [Fintype m] [LinearOrderedRing α]
    (v : m → α) :
    0 ≤ v ⬝ᵥ v := by
  sorry

lemma dotProduct_eq_zero_of_orthogonal [Fintype m] [NonUnitalNonAssocSemiring α]
    (v w : m → α) :
    (v ⬝ᵥ w = 0) → v ⬝ᵥ w = 0 := by
  sorry

lemma dotProduct_sub_left [Fintype m] [NonUnitalNonAssocRing α]
    (u v w : m → α) :
    (u - v) ⬝ᵥ w = u ⬝ᵥ w - v ⬝ᵥ w := by
  sorry

lemma dotProduct_sub_right [Fintype m] [NonUnitalNonAssocRing α]
    (u v w : m → α) :
    u ⬝ᵥ (v - w) = u ⬝ᵥ v - u ⬝ᵥ w := by
  sorry

lemma dotProduct_sum_left [Fintype m] [NonUnitalNonAssocSemiring α]
    {ι} (s : Finset ι) (u : ι → m → α) (v : m → α) :
    (∑ i in s, u i) ⬝ᵥ v = ∑ i in s, u i ⬝ᵥ v := by
  sorry

lemma dotProduct_sum_right [Fintype m] [NonUnitalNonAssocSemiring α]
    {ι} (s : Finset ι) (u : m → α) (v : ι → m → α) :
    u ⬝ᵥ (∑ i in s, v i) = ∑ i in s, u ⬝ᵥ v i := by
  sorry

lemma dotProduct_mulVec [Fintype n] [Fintype m]
    [NonUnitalSemiring α]
    (A : Matrix m n α) (v w : n → α) :
    (A *ᵥ v) ⬝ᵥ w = v ⬝ᵥ (Aᵀ *ᵥ w) := by
  sorry

lemma dotProduct_vecMul [Fintype m] [Fintype n]
    [NonUnitalSemiring α]
    (v w : m → α) (A : Matrix m n α) :
    v ⬝ᵥ (w ᵥ* A) = (Aᵀ *ᵥ v) ⬝ᵥ w := by
  sorry

lemma dotProduct_mulVec_row [Fintype n] [NonUnitalSemiring α]
    (A : Matrix m n α) (v : n → α) (i : m) :
    (A *ᵥ v) i = A.row i ⬝ᵥ v := by
  sorry

lemma dotProduct_vecMul_col [Fintype m] [NonUnitalSemiring α]
    (A : Matrix m n α) (v : m → α) (j : n) :
    (v ᵥ* A) j = v ⬝ᵥ A.col j := by
  sorry

lemma vecMulVec_rank_one [Mul α] (w : m → α) (v : n → α) :
    (Matrix.vecMulVec w v).rank ≤ 1 := by
  sorry

lemma vecMulVec_eq_zero_iff_left [MulZeroOneClass α] [NoZeroDivisors α]
    (w : m → α) (v : n → α) :
    Matrix.vecMulVec w v = 0 ↔ (w = 0 ∨ v = 0) := by
  sorry

lemma vecMulVec_eq_rank_one [CommSemiring α]
    [Nonempty m] [Nonempty n] {w : m → α} {v : n → α}
    (hw : w ≠ 0) (hv : v ≠ 0) :
    (Matrix.vecMulVec w v).rank = 1 := by
  sorry

lemma vecMulVec_diag [Mul α] (w : m → α) (v : m → α) :
    Matrix.diag (Matrix.vecMulVec w v) = fun i => w i * v i := by
  sorry

lemma vecMulVec_scalar [Semiring α]
    (a : α) (w v : m → α) :
    Matrix.vecMulVec (fun i => a * w i) v =
      Matrix.diagonal (fun _ => a) * Matrix.vecMulVec w v := by
  sorry

lemma vecMulVec_scalar_right [Semiring α]
    (a : α) (w v : m → α) :
    Matrix.vecMulVec w (fun i => a * v i) =
      Matrix.vecMulVec w v * Matrix.diagonal (fun _ => a) := by
  sorry

lemma mulVec_vecMulVec_eq_scalar [NonUnitalSemiring α] [Fintype n]
    (u : m → α) (v w : n → α) :
    (Matrix.vecMulVec u v) *ᵥ w =
      MulOpposite.op (v ⬝ᵥ w) • u := by
  sorry

lemma vecMulVec_mulVec_eq_scalar [NonUnitalSemiring α] [Fintype m]
    (u v : m → α) (w : n → α) :
    u ᵥ* Matrix.vecMulVec v w =
      (u ⬝ᵥ v) • w := by
  sorry

lemma mulVec_comp [NonUnitalNonAssocSemiring α] [Fintype n] [Fintype o]
    (A : Matrix m n α) (B : Matrix n o α) (v : o → α) :
    (A * B) *ᵥ v = A *ᵥ (B *ᵥ v) := by
  sorry

lemma vecMul_comp [NonUnitalNonAssocSemiring α] [Fintype n] [Fintype m]
    (v : l → α) (A : Matrix l m α) (B : Matrix m n α) :
    v ᵥ* (A * B) = (v ᵥ* A) ᵥ* B := by
  sorry

lemma mulVec_linear [NonUnitalNonAssocSemiring α] [Fintype n]
    (A : Matrix m n α) :
    IsLinearMap α (fun v : n → α => A *ᵥ v) := by
  sorry

lemma vecMul_linear [NonUnitalNonAssocSemiring α] [Fintype m]
    (A : Matrix m n α) :
    IsLinearMap α (fun v : m → α => v ᵥ* A) := by
  sorry

lemma mulVec_injective_iff [NonUnitalSemiring α] [Fintype n]
    (A : Matrix m n α) :
    Function.Injective (fun v => A *ᵥ v) ↔
      ∀ v, A *ᵥ v = 0 → v = 0 := by
  sorry

lemma vecMul_injective_iff [NonUnitalSemiring α] [Fintype m]
    (A : Matrix m n α) :
    Function.Injective (fun v => v ᵥ* A) ↔
      ∀ v, v ᵥ* A = 0 → v = 0 := by
  sorry

lemma mulVec_map_mulVec [NonUnitalNonAssocSemiring α] [NonUnitalNonAssocSemiring β]
    [Fintype n] (f : α →+* β) (A : Matrix m n α) (v : n → α) :
    (A.map f) *ᵥ (fun i => f (v i)) = fun i => f ((A *ᵥ v) i) := by
  sorry

lemma vecMul_map_vecMul [NonUnitalNonAssocSemiring α] [NonUnitalNonAssocSemiring β]
    [Fintype m] (f : α →+* β) (A : Matrix m n α) (v : m → α) :
    (fun i => f (v i)) ᵥ* (A.map f) = fun i => f ((v ᵥ* A) i) := by
  sorry

lemma mulVec_stdBasis [NonAssocSemiring α] [Fintype n] [DecidableEq n]
    (A : Matrix m n α) (j : n) :
    A *ᵥ (Pi.single j 1 : n → α) = A.col j := by
  sorry

lemma vecMul_stdBasis [NonAssocSemiring α] [Fintype m] [DecidableEq m]
    (A : Matrix m n α) (i : m) :
    (Pi.single i 1 : m → α) ᵥ* A = A.row i := by
  sorry

lemma mulVec_diagonal_left [NonUnitalNonAssocSemiring α] [Fintype m] [DecidableEq m]
    (v w : m → α) :
    Matrix.diagonal v *ᵥ w = fun i => v i * w i := by
  sorry

lemma vecMul_diagonal_right [NonUnitalNonAssocSemiring α] [Fintype m] [DecidableEq m]
    (v w : m → α) :
    v ᵥ* Matrix.diagonal w = fun i => v i * w i := by
  sorry

lemma mulVec_mulVec_eq_dotProduct [NonUnitalSemiring α] [Fintype n] [Fintype m]
    (A : Matrix m n α) (v w : n → α) :
    (A *ᵥ v) ⬝ᵥ w = v ⬝ᵥ (Aᵀ *ᵥ w) := by
  sorry

lemma vecMul_vecMul_eq_dotProduct [NonUnitalSemiring α] [Fintype m] [Fintype n]
    (A : Matrix m n α) (v w : m → α) :
    v ⬝ᵥ (w ᵥ* A) = (Aᵀ *ᵥ v) ⬝ᵥ w := by
  sorry

lemma mulVec_single_coord [NonUnitalNonAssocSemiring α] [Fintype n] [DecidableEq n]
    (A : Matrix m n α) (i : n) (x : α) :
    A *ᵥ (Pi.single i x : n → α) =
      MulOpposite.op x • A.col i := by
  sorry

lemma vecMul_single_coord [NonUnitalNonAssocSemiring α] [Fintype m] [DecidableEq m]
    (A : Matrix m n α) (i : m) (x : α) :
    (Pi.single i x : m → α) ᵥ* A =
      x • A.row i := by
  sorry

lemma mulVec_eq_zero_iff [NonUnitalSemiring α] [Fintype n]
    (A : Matrix m n α) :
    (∀ v, A *ᵥ v = 0) ↔ A = 0 := by
  sorry

lemma vecMul_eq_zero_iff [NonUnitalSemiring α] [Fintype m]
    (A : Matrix m n α) :
    (∀ v, v ᵥ* A = 0) ↔ A = 0 := by
  sorry

lemma mulVec_eq_mulVec_iff [NonUnitalNonAssocSemiring α] [Fintype n]
    (A B : Matrix m n α) :
    (∀ v, A *ᵥ v = B *ᵥ v) ↔ A = B := by
  sorry

lemma vecMul_eq_vecMul_iff [NonUnitalNonAssocSemiring α] [Fintype m]
    (A B : Matrix m n α) :
    (∀ v, v ᵥ* A = v ᵥ* B) ↔ A = B := by
  sorry

lemma mulVec_mul_basis [NonAssocSemiring α] [Fintype n] [DecidableEq n]
    (A B : Matrix n n α) (i : n) :
    (A * B) *ᵥ (Pi.single i 1 : n → α)
      = A *ᵥ (B *ᵥ (Pi.single i 1)) := by
  sorry

lemma vecMul_mul_basis [NonAssocSemiring α] [Fintype n] [DecidableEq n]
    (A B : Matrix n n α) (i : n) :
    (Pi.single i 1 : n → α) ᵥ* (A * B)
      = ((Pi.single i 1) ᵥ* A) ᵥ* B := by
  sorry

lemma dotProduct_one_left [Fintype n] [MulOneClass α] [AddCommMonoid α]
    (v : n → α) :
    (fun _ => (1 : α)) ⬝ᵥ v = ∑ i, v i := by
  sorry

lemma dotProduct_one_right [Fintype n] [MulOneClass α] [AddCommMonoid α]
    (v : n → α) :
    v ⬝ᵥ (fun _ => (1 : α)) = ∑ i, v i := by
  sorry

lemma dotProduct_pow_self [Fintype n] [Semiring α]
    (v : n → α) (k : ℕ) :
    v ⬝ᵥ (fun i => v i ^ k) = ∑ i, v i * v i ^ k := by
  sorry

lemma mulVec_pow [Semiring α] [Fintype n] [DecidableEq n]
    (A : Matrix n n α) (v : n → α) (k : ℕ) :
    (A ^ k) *ᵥ v =
      ∑ i in Finset.range (k.succ), ((A ^ i) *ᵥ v) := by
  sorry

lemma vecMul_pow [Semiring α] [Fintype n] [DecidableEq n]
    (A : Matrix n n α) (v : n → α) (k : ℕ) :
    v ᵥ* (A ^ k) =
      ∑ i in Finset.range (k.succ), (v ᵥ* (A ^ i)) := by
  sorry

lemma mulVec_transpose_mulVec [NonUnitalCommSemiring α]
    [Fintype n] [Fintype m]
    (A : Matrix m n α) (v : n → α) :
    Aᵀ *ᵥ v = v ᵥ* A := by
  sorry

lemma vecMul_transpose_vecMul [NonUnitalCommSemiring α]
    [Fintype n] [Fintype m]
    (A : Matrix m n α) (v : m → α) :
    v ᵥ* Aᵀ = A *ᵥ v := by
  sorry

lemma dotProduct_mulVec_mulVec [NonUnitalSemiring α]
    [Fintype n] [Fintype m]
    (A : Matrix m n α) (v w : n → α) :
    (A *ᵥ v) ⬝ᵥ (A *ᵥ w) =
      v ⬝ᵥ (Aᵀ * A *ᵥ w) := by
  sorry

lemma dotProduct_vecMul_vecMul [NonUnitalSemiring α]
    [Fintype n] [Fintype m]
    (A : Matrix m n α) (v w : m → α) :
    (v ᵥ* A) ⬝ᵥ (w ᵥ* A) =
      (Aᵀ *ᵥ v) ⬝ᵥ (Aᵀ *ᵥ w) := by
  sorry

lemma dotProduct_isSymm_mulVec [Fintype n] [NonUnitalSemiring α]
    (A : Matrix n n α) (hA : Aᵀ = A) (v w : n → α) :
    (A *ᵥ v) ⬝ᵥ w = v ⬝ᵥ (A *ᵥ w) := by
  sorry

lemma dotProduct_isSymm_vecMul [Fintype n] [NonUnitalSemiring α]
    (A : Matrix n n α) (hA : Aᵀ = A) (v w : n → α) :
    v ⬝ᵥ (w ᵥ* A) = (v ᵥ* A) ⬝ᵥ w := by
  sorry
