import Mathlib

@[simp]
lemma diagonal_apply_ne_iff [Zero α] [DecidableEq n] (d : n → α) {i j : n} (h : i ≠ j) :
    diagonal d i j = 0 := by
  sorry

lemma diagonal_eq_iff [Zero α] [DecidableEq n] {d₁ d₂ : n → α} :
    diagonal d₁ = diagonal d₂ ↔ d₁ = d₂ := by
  sorry

lemma diagonal_inj_iff [Zero α] [DecidableEq n] {d₁ d₂ : n → α} :
    diagonal d₁ = diagonal d₂ ↔ ∀ i, d₁ i = d₂ i := by
  sorry

lemma diagonal_congr [Zero α] [DecidableEq n] {d₁ d₂ : n → α}
    (h : ∀ i, d₁ i = d₂ i) : diagonal d₁ = diagonal d₂ := by
  sorry

lemma diagonal_comp_congr [Zero α] [DecidableEq n] {d : n → α} {e₁ e₂ : m → n}
    (he : ∀ i, e₁ i = e₂ i) :
    (diagonal d).submatrix e₁ e₁ = (diagonal d).submatrix e₂ e₂ := by
  sorry

lemma diagonal_eq_zero_iff [Zero α] [DecidableEq n] {d : n → α} :
    diagonal d = (0 : Matrix n n α) ↔ ∀ i, d i = 0 := by
  sorry

lemma diagonal_ne_zero_iff [Zero α] [DecidableEq n] {d : n → α} :
    diagonal d ≠ (0 : Matrix n n α) ↔ ∃ i, d i ≠ 0 := by
  sorry

lemma diagonal_eq_scalar [Zero α] [DecidableEq n] (a : α) :
    diagonal (fun _ : n => a) = Matrix.scalar n a := by
  sorry

lemma diagonal_comp [Zero α] [DecidableEq n] {d : n → α} {e : m → n} :
    diagonal (d ∘ e) = (diagonal d).submatrix e e := by
  sorry

lemma diagonal_reindex_equiv [Zero α] [DecidableEq n] (d : n → α) (e : n ≃ n) :
    (diagonal d).reindex e e = diagonal (d ∘ e.symm) := by
  sorry

lemma diagonal_reindex_embedding [Zero α] [DecidableEq n] (d : n → α) (e : n ↪ n) :
    (diagonal d).submatrix e e = diagonal (d ∘ e) := by
  sorry

lemma diagonal_inj [Zero α] [DecidableEq n] :
    Function.LeftInverse diag (@diagonal n _ _ _ _ _) := by
  sorry

lemma diag_comp_diagonal [Zero α] [DecidableEq n] (d : n → α) :
    diag (diagonal d) = d := by
  sorry

lemma diag_diagonal_comp [Zero α] [DecidableEq n] (d : n → α) :
    diag (diagonal (diag (diagonal d))) = d := by
  sorry

lemma diagonal_diag [Zero α] [DecidableEq n] (M : Matrix n n α) :
    diagonal (diag M) = Matrix.diagonal (diag M) := by
  sorry

lemma diag_diagonal_mul [Semiring α] [DecidableEq n] (d₁ d₂ : n → α) :
    diag (diagonal d₁ ⬝ diagonal d₂) = fun i => d₁ i * d₂ i := by
  sorry

lemma diag_mul_diag [Semiring α] [DecidableEq n] (A B : Matrix n n α) :
    diag (diagonal (diag A) ⬝ B) = fun i => A i i * B i i := by
  sorry

lemma diag_mul_left [Semiring α] (A B : Matrix n n α) :
    diag (A ⬝ B) = fun i => ∑ j, A i j * B j i := by
  sorry

lemma diag_mul_right [Semiring α] (A B : Matrix n n α) :
    diag (A ⬝ B) = fun i => ∑ j, A i j * B j i := by
  sorry

lemma diag_smul_mul [Semiring R] [Semiring α] [SMul R α] [IsScalarTower R α α]
    (r : R) (A : Matrix n n α) :
    diag ((r • A) ⬝ A) = fun i => r • ∑ j, A i j * A j i := by
  sorry

lemma diag_map_mul [Semiring α] [Semiring β] (f : α →+* β) (A B : Matrix n n α) :
    diag ((A ⬝ B).map f) = f ∘ diag (A ⬝ B) := by
  sorry

lemma diag_conjTranspose [Semiring α] [StarSemiring α] (A : Matrix n n α) :
    diag Aᴴ = fun i => star (A i i) := by
  sorry

lemma diag_conjTranspose_eq [Semiring α] [StarSemiring α] (A : Matrix n n α) :
    diag Aᴴ = star ∘ diag A := by
  sorry

lemma diag_blockDiagonal [Zero α] (M : n → Matrix m m α) :
    diag (Matrix.blockDiagonal M) = fun i => (M i) i i := by
  sorry

lemma diagonal_map_mul [Zero α] [Zero β] [DecidableEq n]
    {f : α → β} (hf : f 0 = 0) (d₁ d₂ : n → α) :
    (diagonal d₁ ⬝ diagonal d₂).map f = diagonal (fun i => f (d₁ i * d₂ i)) := by
  sorry

lemma diagonal_one_mul [Semiring α] [DecidableEq n] (d : n → α) :
    (1 : Matrix n n α) ⬝ diagonal d = diagonal d := by
  sorry

lemma diagonal_mul_one [Semiring α] [DecidableEq n] (d : n → α) :
    diagonal d ⬝ (1 : Matrix n n α) = diagonal d := by
  sorry

lemma diagonal_mul_diagonal [Semiring α] [DecidableEq n] (d₁ d₂ : n → α) :
    diagonal d₁ ⬝ diagonal d₂ = diagonal fun i => d₁ i * d₂ i := by
  sorry

lemma diagonal_pow [Semiring α] [DecidableEq n] (d : n → α) (k : ℕ) :
    (diagonal d) ^ k = diagonal fun i => (d i) ^ k := by
  sorry

lemma diagonal_isROrC_isHermitian [IsROrC α] [DecidableEq n] (d : n → α) :
    Matrix.IsHermitian (diagonal d) ↔ ∀ i, IsROrC.isReal (d i) := by
  sorry

lemma diagonal_isHermitian_iff [Semiring α] [StarSemiring α] [DecidableEq n] (d : n → α) :
    Matrix.IsHermitian (diagonal d) ↔ ∀ i, star (d i) = d i := by
  sorry

lemma diag_scalar [Semiring α] (a : α) :
    diag (Matrix.scalar n a) = fun _ : n => a := by
  sorry

lemma diagonal_eq_scalar_iff [Zero α] [DecidableEq n] (d : n → α) (a : α) :
    diagonal d = Matrix.scalar n a ↔ ∀ i, d i = a := by
  sorry

lemma diagonal_isDiag [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.IsDiag (diagonal d) := by
  sorry

lemma isDiag_iff [Zero α] [DecidableEq n] (A : Matrix n n α) :
    Matrix.IsDiag A ↔ ∀ i j, i ≠ j → A i j = 0 := by
  sorry

lemma diag_eq_iff [Zero α] [DecidableEq n] (A B : Matrix n n α) :
    diag A = diag B ↔ ∀ i, A i i = B i i := by
  sorry

lemma diag_injective [Zero α] [DecidableEq n] :
    Function.Injective (diag : Matrix n n α → n → α) := by
  sorry

lemma diag_comp_diag [Zero α] (A : Matrix n n α) :
    diag (Matrix.diagonal (diag A)) = diag A := by
  sorry

lemma diag_submatrix_diagonal [Zero α] [DecidableEq m] [DecidableEq l] (d : m → α) (e : l → m)
    (he : Function.Injective e) :
    diag ((diagonal d).submatrix e e) = d ∘ e := by
  sorry

lemma diag_block [Zero α] (A₁₁ : Matrix m m α) (A₁₂ : Matrix m n α)
    (A₂₁ : Matrix n m α) (A₂₂ : Matrix n n α) :
    diag (Matrix.block A₁₁ A₁₂ A₂₁ A₂₂) =
      Sum.elim (diag A₁₁) (diag A₂₂) := by
  sorry

lemma diag_map_ringHom [Semiring α] [Semiring β] (f : α →+* β) (A : Matrix n n α) :
    diag (A.map f) = f ∘ diag A := by
  sorry

lemma diag_mul_diagonal [Semiring α] [DecidableEq n] (A : Matrix n n α) (d : n → α) :
    diag (A ⬝ diagonal d) = fun i => A i i * d i := by
  sorry

lemma diag_diagonal_mul [Semiring α] [DecidableEq n] (d : n → α) (A : Matrix n n α) :
    diag (diagonal d ⬝ A) = fun i => d i * A i i := by
  sorry

lemma diag_updateRow_self [Zero α] (A : Matrix n n α) (i : n) (r : n → α) :
    diag (A.updateRow i r) i = r i := by
  sorry

lemma diag_updateRow_ne [Zero α] (A : Matrix n n α) {i j : n} (h : j ≠ i) (r : n → α) :
    diag (A.updateRow i r) j = A j j := by
  sorry

lemma diag_updateColumn_self [Zero α] (A : Matrix n n α) (i : n) (c : n → α) :
    diag (A.updateColumn i c) i = c i := by
  sorry

lemma diag_updateColumn_ne [Zero α] (A : Matrix n n α) {i j : n} (h : j ≠ i) (c : n → α) :
    diag (A.updateColumn i c) j = A j j := by
  sorry

lemma diag_diagonal_eq_map [Zero α] [DecidableEq n] {d : n → α} :
    diag (diagonal d) = d := by
  sorry

lemma diag_sum [Add α] (s : Finset ι) (f : ι → Matrix n n α) :
    diag (∑ i in s, f i) = ∑ i in s, diag (f i) := by
  sorry

lemma diag_finset_sum [AddCommMonoid α] (s : Finset ι) (f : ι → Matrix n n α) :
    diag (∑ i in s, f i) = ∑ i in s, diag (f i) := by
  sorry

lemma diagonal_finset_sum [AddZeroClass α] [DecidableEq n]
    (s : Finset ι) (f : ι → n → α) :
    diagonal (fun i => ∑ j in s, f j i) =
      ∑ j in s, diagonal (f j) := by
  sorry

lemma diagonal_inv [DivisionRing α] [DecidableEq n] (d : n → α)
    (h : ∀ i, d i ≠ 0) :
    (diagonal d)⁻¹ = diagonal fun i => (d i)⁻¹ := by
  sorry

lemma diagonal_nonempty_iff [Zero α] [DecidableEq n] {d : n → α} :
    (∃ i, d i ≠ 0) ↔ diagonal d ≠ (0 : Matrix n n α) := by
  sorry

lemma diagonal_trace_eq_sum [Semiring α] [DecidableEq n] (d : n → α) :
    Matrix.trace (diagonal d) = ∑ i, d i := by
  sorry

lemma trace_eq_sum_diag [Semiring α] (A : Matrix n n α) :
    Matrix.trace A = ∑ i, A i i := by
  sorry

lemma trace_eq_sum_diag' [Semiring α] (A : Matrix n n α) :
    Matrix.trace A = ∑ i, diag A i := by
  sorry

lemma diag_kronecker [Semiring α] (A : Matrix m m α) (B : Matrix n n α) :
    diag (Matrix.kronecker A B) =
      fun ij => A ij.1 ij.1 * B ij.2 ij.2 := by
  sorry

lemma diagonal_smul_right [Zero α] [SMulZeroClass R α] [DecidableEq n]
    (r : R) (d : n → α) :
    diagonal (fun i => d i • r) = diagonal d • (r : Matrix n n α) := by
  sorry

lemma diagonal_smul_left [Zero α] [SMulZeroClass R α] [DecidableEq n]
    (r : R) (d : n → α) :
    diagonal (fun i => r • d i) = (r : Matrix n n α) • diagonal d := by
  sorry

lemma diagonal_diag_mul [Semiring α] [DecidableEq n] (A : Matrix n n α) :
    diagonal (diag A) ⬝ A = A ⬝ diagonal (fun i => 1) := by
  sorry

lemma diag_transpose_mul [Semiring α] (A : Matrix n n α) :
    diag (Aᵀ ⬝ A) = fun i => ∑ j, A j i * A j i := by
  sorry

lemma diag_mul_transpose [Semiring α] (A : Matrix n n α) :
    diag (A ⬝ Aᵀ) = fun i => ∑ j, A i j * A i j := by
  sorry

lemma diagonal_isSymm [Zero α] [DecidableEq n] (d : n → α) :
    Matrix.IsSymm (diagonal d) := by
  sorry

lemma diagonal_transpose_eq_self [Zero α] [DecidableEq n] (d : n → α) :
    (diagonal d)ᵀ = diagonal d := by
  sorry

lemma diag_one_mul [Semiring α] [DecidableEq n] (A : Matrix n n α) :
    diag ((1 : Matrix n n α) ⬝ A) = diag A := by
  sorry

lemma diag_mul_one [Semiring α] [DecidableEq n] (A : Matrix n n α) :
    diag (A ⬝ (1 : Matrix n n α)) = diag A := by
  sorry

lemma diag_natCast [AddMonoidWithOne α] (k : ℕ) :
    diag (k : Matrix n n α) = fun _ : n => k := by
  sorry

lemma diag_intCast [AddGroupWithOne α] (k : ℤ) :
    diag (k : Matrix n n α) = fun _ : n => k := by
  sorry

lemma diag_ofNat [AddMonoidWithOne α] (k : ℕ) [k.AtLeastTwo] :
    diag (OfNat.ofNat k : Matrix n n α) = fun _ : n => (OfNat.ofNat k : α) := by
  sorry

lemma diag_diagonal_map [Zero α] [Zero β] {f : α → β} (hf : f 0 = 0) (d : n → α) :
    diag ((diagonal d).map f) = fun i => f (d i) := by
  sorry

lemma diag_congr (A B : Matrix n n α) (h : A = B) :
    diag A = diag B := by
  sorry

lemma diagonal_congr' [Zero α] [DecidableEq n] (d₁ d₂ : n → α)
    (h : d₁ = d₂) : diagonal d₁ = diagonal d₂ := by
  sorry

lemma diag_smul_right [SMul R α] (r : R) (A : Matrix n n α) :
    diag (A • r) = fun i => A i i • r := by
  sorry

lemma diag_blockDiagonal' [Zero α] (M : ι → Matrix n n α) (i : ι × n) :
    diag (Matrix.blockDiagonal M) ⟨i.1, i.2⟩ = (M i.1) i.2 i.2 := by
  sorry

lemma diag_diagonal_submatrix [Zero α] [DecidableEq m] (d : m → α) (e : n → m) :
    diag ((diagonal d).submatrix e e) = d ∘ e := by
  sorry

lemma diag_diagonal_update [Zero α] [DecidableEq n] (d : n → α) (i : n) (a : α) :
    diag (Matrix.diagonal (Function.update d i a)) =
      Function.update d i a := by
  sorry

lemma diagonal_diag_eq_self_of_isDiag [Zero α] [DecidableEq n]
    {A : Matrix n n α} (h : Matrix.IsDiag A) :
    diagonal (diag A) = A := by
  sorry

lemma diag_reindex (e : n ≃ n) (A : Matrix n n α) :
    diag (A.reindex e e) = diag A ∘ e.symm := by
  sorry

lemma diag_submatrix' (A : Matrix m m α) (e : n → m) :
    diag (A.submatrix e e) = diag A ∘ e := by
  sorry

lemma diag_map_linear [Semiring α] [Semiring β] (f : α →+* β) (A : Matrix n n α) :
    diag (A.map f) = fun i => f (A i i) := by
  sorry

lemma diag_add_eq [Add α] (A B : Matrix n n α) (i : n) :
    diag (A + B) i = A i i + B i i := by
  sorry

lemma diag_zero_eq [Zero α] (i : n) :
    diag (0 : Matrix n n α) i = 0 := by
  sorry

lemma diag_neg_eq [Neg α] (A : Matrix n n α) (i : n) :
    diag (-A) i = - A i i := by
  sorry

lemma diag_sub_eq [Sub α] (A B : Matrix n n α) (i : n) :
    diag (A - B) i = A i i - B i i := by
  sorry

lemma diag_smul_eq [SMul R α] (r : R) (A : Matrix n n α) (i : n) :
    diag (r • A) i = r • A i i := by
  sorry

lemma diag_transpose_eq (A : Matrix n n α) (i : n) :
    diag Aᵀ i = A i i := by
  sorry

lemma diagonal_comp_update [Zero α] [DecidableEq n]
    (d : n → α) (i : n) (a : α) :
    diagonal (Function.update d i a) =
      (diagonal d).updateColumn i (Pi.single i a) := by
  sorry

lemma diag_updateRow_diag [Zero α] (d : n → α) (i : n) :
    diag (Matrix.diagonal d).updateRow i (Pi.single i (d i)) = d := by
  sorry

lemma diag_updateColumn_diag [Zero α] (d : n → α) (i : n) :
    diag (Matrix.diagonal d).updateColumn i (Pi.single i (d i)) = d := by
  sorry
