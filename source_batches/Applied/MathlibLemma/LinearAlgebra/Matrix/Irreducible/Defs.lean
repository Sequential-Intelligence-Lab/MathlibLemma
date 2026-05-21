import Mathlib

/-- In a strongly connected quiver, every vertex has a nontrivial outgoing path. -/
lemma Quiver.IsSStronglyConnected.exists_nontrivial_path_from
    {V : Type*} [Quiver V] (h : Quiver.IsSStronglyConnected V) (v : V) :
    ∃ w : V, ∃ p : Quiver.Path v w, 0 < p.length := by
  sorry

/-- In a strongly connected quiver, every vertex has a nontrivial incoming path. -/
lemma Quiver.IsSStronglyConnected.exists_nontrivial_path_to
    {V : Type*} [Quiver V] (h : Quiver.IsSStronglyConnected V) (v : V) :
    ∃ w : V, ∃ p : Quiver.Path w v, 0 < p.length := by
  sorry

/-- In a finite strongly connected quiver, every vertex lies on a directed cycle. -/
lemma Quiver.IsSStronglyConnected.exists_cycle_through
    {V : Type*} [Quiver V] [Fintype V] (h : Quiver.IsSStronglyConnected V) (v : V) :
    ∃ p : Quiver.Path v v, 0 < p.length := by
  sorry

/-- In a finite quiver, any vertex that can reach all others is in a strongly connected component
equal to the whole vertex set. -/
lemma Quiver.exists_unique_strongComponent_of_reaches_all
    {V : Type*} [Quiver V] [Fintype V]
    (v : V)
    (h : ∀ w, Nonempty (Quiver.Path v w)) :
    ∀ w, Nonempty (Quiver.Path w v) := by
  sorry

/-- A nonempty strongly connected quiver has at least one cycle. -/
lemma Quiver.exists_cycle_of_nonempty_stronglyConnected
    {V : Type*} [Quiver V] [Fintype V]
    (h : Quiver.IsSStronglyConnected V) :
    ∃ v : V, ∃ p : Quiver.Path v v, 0 < p.length := by
  sorry

/-- If every vertex of a finite quiver has out-degree at least one, then there exists a directed
cycle. -/
lemma Quiver.exists_cycle_of_outDegree_pos
    {V : Type*} [Quiver V] [Fintype V]
    (h : ∀ v : V, ¬ IsEmpty (Σ w, v ⟶ w)) :
    ∃ v : V, ∃ p : Quiver.Path v v, 0 < p.length := by
  sorry

/-- If every vertex of a finite quiver has in-degree at least one, there exists a directed cycle. -/
lemma Quiver.exists_cycle_of_inDegree_pos
    {V : Type*} [Quiver V] [Fintype V]
    (h : ∀ v : V, ¬ IsEmpty (Σ w, w ⟶ v)) :
    ∃ v : V, ∃ p : Quiver.Path v v, 0 < p.length := by
  sorry

/-- Concatenating paths increases length additively. -/
lemma Quiver.Path.length_comp'
    {V : Type*} [Quiver V] {a b c : V}
    (p₁ : Quiver.Path a b) (p₂ : Quiver.Path b c) :
    (p₁.comp p₂).length = p₁.length + p₂.length := by
  sorry

/-- For a nontrivial path, there is a proper nontrivial prefix. -/
lemma Quiver.Path.exists_nontrivial_prefix
    {V : Type*} [Quiver V] {a b : V}
    (p : Quiver.Path a b) (h : 1 ≤ p.length) :
    ∃ c : V, ∃ q : Quiver.Path a c, 0 < q.length ∧ q.length < p.length := by
  sorry

/-- A path of length at least two can be split into three nonempty parts. -/
lemma Quiver.Path.exists_three_way_decomposition
    {V : Type*} [Quiver V] {a b : V}
    (p : Quiver.Path a b) (h : 2 ≤ p.length) :
    ∃ c d : V, ∃ p₁ : Quiver.Path a c,
      ∃ p₂ : Quiver.Path c d,
      ∃ p₃ : Quiver.Path d b,
      0 < p₁.length ∧ 0 < p₂.length ∧ 0 < p₃.length ∧
        p = p₁.comp (p₂.comp p₃) := by
  sorry

/-- A path is uniquely determined by its start, end, length, and list of intermediate vertices. -/
lemma Quiver.Path.ext_of_vertices_list
    {V : Type*} [Quiver V] {a b : V}
    (p q : Quiver.Path a b)
    (hL : p.length = q.length)
    (hverts : p.vertices = q.vertices) :
    p = q := by
  sorry

/-- Nonnegativity is preserved under matrix multiplication over a `LinearOrderedRing`. -/
lemma Matrix.mul_nonneg
    {m n p R : Type*} [LinearOrderedRing R]
    (A : Matrix m n R) (B : Matrix n p R)
    (hA : ∀ i j, 0 ≤ A i j) (hB : ∀ i j, 0 ≤ B i j) :
    ∀ i j, 0 ≤ (A ⬝ B) i j := by
  sorry

/-- Strict positivity of one positive entry in each row is preserved under multiplication on the
right by a nonnegative matrix. -/
lemma Matrix.exists_pos_row_of_mul_right
    {m n p R : Type*} [LinearOrderedRing R]
    (A : Matrix m n R) (B : Matrix n p R)
    (hA : ∀ i, ∃ j, 0 < A i j)
    (hB : ∀ i j, 0 ≤ B i j) :
    ∀ i, ∃ k, 0 < (A ⬝ B) i k := by
  sorry

/-- Strict positivity of one positive entry in each column is preserved under multiplication on the
left by a nonnegative matrix. -/
lemma Matrix.exists_pos_col_of_mul_left
    {m n p R : Type*} [LinearOrderedRing R]
    (A : Matrix m n R) (B : Matrix n p R)
    (hA : ∀ j, ∃ i, 0 < A i j)
    (hB : ∀ i j, 0 ≤ B i j) :
    ∀ j, ∃ k, 0 < (A ⬝ B) k j := by
  sorry

/-- Entrywise nonnegativity is preserved under taking powers of a square matrix. -/
lemma Matrix.pow_nonneg
    {n R : Type*} [LinearOrderedRing R]
    (A : Matrix n n R)
    (hA : ∀ i j, 0 ≤ A i j) :
    ∀ k i j, 0 ≤ (A ^ k) i j := by
  sorry

/-- If all diagonal entries of a nonnegative matrix are strictly positive, then all diagonal entries
of a sufficiently large power are strictly positive. -/
lemma Matrix.exists_pow_diag_pos_of_diag_pos
    {n R : Type*} [LinearOrderedRing R]
    (A : Matrix n n R)
    (hA : ∀ i j, 0 ≤ A i j)
    (hdiag : ∀ i, 0 < A i i) :
    ∃ k > 0, ∀ i, 0 < (A ^ k) i i := by
  sorry

/-- In an irreducible nonnegative matrix, every diagonal entry of some power is strictly positive. -/
lemma Matrix.IsIrreducible.exists_pow_diag_pos
    {n R : Type*} [LinearOrderedRing R]
    [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsIrreducible A) :
    ∃ k > 0, ∀ i, 0 < (A ^ k) i i := by
  sorry

/-- If a nonnegative matrix is primitive, then all entries of sufficiently large powers are strictly
positive. -/
lemma Matrix.IsPrimitive.exists_pow_succ_pos
    {n R : Type*} [LinearOrderedRing R]
    [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A) :
    ∃ N, ∀ k ≥ N, ∀ i j, 0 < (A ^ k) i j := by
  sorry

/-- A primitive matrix has strictly positive diagonal. -/
lemma Matrix.IsPrimitive.diag_pos
    {n R : Type*} [LinearOrderedRing R]
    [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A) :
    ∀ i, 0 < A i i := by
  sorry

/-- A primitive matrix has at least one strictly positive entry. -/
lemma Matrix.IsPrimitive.exists_pos
    {n R : Type*} [LinearOrderedRing R]
    [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A) :
    ∃ i j, 0 < A i j := by
  sorry

/-- For a nonnegative matrix, primitive implies that the norm of powers grows at most
exponentially with the spectral radius. (Rough Perron-Frobenius inspired statement.) -/
lemma Matrix.IsPrimitive.norm_pow_le_spectralRadius_pow
    {n R : Type*} [IsROrC R] [Fintype n]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A)
    (k : ℕ) :
    ∥A ^ k∥ ≤ (Matrix.spectralRadius A) ^ k * ∥(1 : Matrix n n R)∥ := by
  sorry

/-- For a nonnegative irreducible matrix over `ℝ`, there exists a positive eigenvector associated
to the spectral radius. -/
lemma Matrix.IsIrreducible.exists_pos_eigenvector_spectralRadius
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsIrreducible A)
    (hA_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ v : n → ℝ, (∀ i, 0 < v i) ∧
      A.mulVec v = (Matrix.spectralRadius A) • v := by
  sorry

/-- For a primitive nonnegative matrix over `ℝ`, the spectral radius is a simple eigenvalue. -/
lemma Matrix.IsPrimitive.spectralRadius_simple
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (hA_nonneg : ∀ i j, 0 ≤ A i j) :
    Module.rank ℝ (LinearMap.eigenspace A.toLinearMap (Matrix.spectralRadius A)) = 1 := by
  sorry

/-- A primitive matrix is aperiodic in the sense that the gcd of cycle lengths is 1. -/
lemma Matrix.IsPrimitive.gcd_cycle_lengths_eq_one
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A) :
    Nat.gcd (Finset.univ.image (fun (p : Σ i : n, Quiver.Path i i) => p.2.length)) = 1 := by
  sorry

/-- For an irreducible matrix, the gcd of lengths of closed walks is the index of imprimitivity. -/
lemma Matrix.IsIrreducible.gcd_cycle_lengths_eq_period
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsIrreducible A) :
    ∃ d ≥ 1,
      Nat.gcd (Finset.univ.image (fun (p : Σ i : n, Quiver.Path i i) => p.2.length)) = d := by
  sorry

/-- A primitive matrix has period one. -/
lemma Matrix.IsPrimitive.period_eq_one
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n] [Nontrivial R] [PosMulStrictMono R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A) :
    ∀ i, Nat.gcd (Finset.univ.image (fun (p : Σ (p' : Quiver.Path i i), True) => p'.1.length)) = 1 := by
  sorry

/-- Two matrices with the same associated quiver have the same pattern of zero/nonzero entries. -/
lemma Matrix.toQuiver_eq_iff_pos_pattern
    {n R : Type*} [Ring R] [LinearOrder R]
    (A B : Matrix n n R) :
    Matrix.toQuiver A = Matrix.toQuiver B ↔
      ∀ i j, (0 < A i j ↔ 0 < B i j) := by
  sorry

/-- Positivity of an entry is determined by the quiver. -/
lemma Matrix.toQuiver_pos_iff
    {n R : Type*} [Ring R] [LinearOrder R]
    (A : Matrix n n R) (i j : n) :
    (0 < A i j) ↔ Nonempty (Quiver.Hom i j) := by
  sorry

/-- The quiver of a nonnegative matrix has at least one edge from each row index that has a
strictly positive entry. -/
lemma Matrix.toQuiver_exists_edge_of_pos
    {n R : Type*} [Ring R] [LinearOrder R]
    (A : Matrix n n R) (i : n)
    (h : ∃ j, 0 < A i j) :
    ¬ IsEmpty (Σ j, (Matrix.toQuiver A).Hom i j) := by
  sorry

/-- A matrix is irreducible if and only if its transpose is irreducible (variant with explicit
nonnegativity). -/
lemma Matrix.isIrreducible_iff_isIrreducible_transpose'
    {n R : Type*} [Ring R] [LinearOrder R]
    (A : Matrix n n R)
    (hA : ∀ i j, 0 ≤ A i j) :
    A.IsIrreducible ↔ Aᵀ.IsIrreducible := by
  sorry

/-- If a matrix is irreducible, then its transpose is also irreducible (no extra assumptions). -/
lemma Matrix.IsIrreducible.transpose'
    {n R : Type*} [Ring R] [LinearOrder R]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    Aᵀ.IsIrreducible := by
  sorry

/-- If a matrix is primitive, then its transpose is also primitive. -/
lemma Matrix.IsPrimitive.transpose
    {n R : Type*} [Ring R] [LinearOrder R]
    [Fintype n] [DecidableEq n] [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsPrimitive) :
    Aᵀ.IsPrimitive := by
  sorry

/-- A nonnegative block upper triangular matrix is irreducible only if it has a single diagonal
block. -/
lemma Matrix.IsIrreducible.blockUpperTriangular_eq_single_block
    {n₁ n₂ R : Type*} [LinearOrderedRing R]
    (A11 : Matrix n₁ n₁ R) (A12 : Matrix n₁ n₂ R)
    (A22 : Matrix n₂ n₂ R)
    (h : (Matrix.blockDiag A11 A22).IsIrreducible)
    (hA_nonneg : ∀ i j, 0 ≤ (Matrix.blockDiag A11 A22) i j) :
    (Subsingleton n₁ ∧ IsEmpty n₂) ∨ (Subsingleton n₂ ∧ IsEmpty n₁) := by
  sorry

/-- If a nonnegative matrix is reducible, then its quiver is not strongly connected. -/
lemma Matrix.not_isIrreducible_iff_not_stronglyConnected
    {n R : Type*} [Ring R] [LinearOrder R]
    {A : Matrix n n R}
    (hA : ∀ i j, 0 ≤ A i j) :
    ¬ A.IsIrreducible ↔
      ∃ (i j : n), i ≠ j ∧
        (¬ Nonempty (Quiver.Path i j) ∨ ¬ Nonempty (Quiver.Path j i)) := by
  sorry

/-- For a nonnegative matrix, irreducibility is invariant under permutation similarity. -/
lemma Matrix.IsIrreducible.conj_perm
    {n R : Type*} [Ring R] [LinearOrder R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R} (h : A.IsIrreducible)
    (σ : Equiv.Perm n) :
    (Matrix.reindex σ σ A).IsIrreducible := by
  sorry

/-- For a nonnegative matrix, primitivity is invariant under permutation similarity. -/
lemma Matrix.IsPrimitive.conj_perm
    {n R : Type*} [Ring R] [LinearOrder R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R} (h : A.IsPrimitive)
    (σ : Equiv.Perm n) :
    (Matrix.reindex σ σ A).IsPrimitive := by
  sorry

/-- If a nonnegative matrix is irreducible, then every power has no zero row. -/
lemma Matrix.IsIrreducible.no_zero_row_pow
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    ∀ k i, ∃ j, 0 < (A ^ k) i j := by
  sorry

/-- If a nonnegative matrix is irreducible, then every power has no zero column. -/
lemma Matrix.IsIrreducible.no_zero_col_pow
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    ∀ k j, ∃ i, 0 < (A ^ k) i j := by
  sorry

/-- For an irreducible nonnegative matrix, the digraph is strongly connected. -/
lemma Matrix.IsIrreducible.toQuiver_stronglyConnected
    {n R : Type*} [Ring R] [LinearOrder R]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    Quiver.IsSStronglyConnected (Matrix.toQuiver A) := by
  sorry

/-- A strongly connected quiver with a self-loop at every vertex corresponds to a matrix with
positive diagonal. -/
lemma Matrix.toQuiver_selfLoop_iff_diag_pos
    {n R : Type*} [Ring R] [LinearOrder R]
    (A : Matrix n n R) :
    (∀ i, Nonempty ((Matrix.toQuiver A).Hom i i)) ↔ ∀ i, 0 < A i i := by
  sorry

/-- A primitive stochastic matrix has all entries bounded below by a positive constant in
sufficiently high powers. -/
lemma Matrix.IsPrimitive.exists_pos_lowerBound_pow_stochastic
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h_prim : A.IsPrimitive)
    (h_stoch : ∀ i, ∑ j, A i j = 1 ∧ ∀ j, 0 ≤ A i j) :
    ∃ N ε > (0 : ℝ), ∀ k ≥ N, ∀ i j, ε ≤ (A ^ k) i j := by
  sorry

/-- For a primitive stochastic matrix, powers converge to a rank-one projection. -/
lemma Matrix.IsPrimitive.tendsto_pow_stochastic
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h_prim : A.IsPrimitive)
    (h_stoch : ∀ i, ∑ j, A i j = 1 ∧ ∀ j, 0 ≤ A i j) :
    ∃ v w : n → ℝ, (∀ i, 0 < v i) ∧ (∀ j, 0 < w j) ∧
      Tendsto (fun k : ℕ => A ^ k)
        atTop
        (𝓝 (Matrix.outerProduct v w)) := by
  sorry

/-- If a nonnegative matrix has a positive power, then it is irreducible. -/
lemma Matrix.exists_pow_pos_isIrreducible
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R}
    (hA : ∀ i j, 0 ≤ A i j)
    (hpos : ∃ k > 0, ∀ i j, 0 < (A ^ k) i j) :
    A.IsIrreducible := by
  sorry

/-- If a matrix is irreducible and nonnegative, then every entry of some power is strictly positive. -/
lemma Matrix.IsIrreducible.exists_pow_all_pos
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R}
    (h : A.IsIrreducible) :
    ∃ k > 0, ∀ i j, 0 < (A ^ k) i j := by
  sorry

/-- A nonnegative irreducible matrix is primitive if and only if it has period one. -/
lemma Matrix.IsIrreducible.isPrimitive_iff_period_one
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    A.IsPrimitive ↔
      (Nat.gcd (Finset.univ.image
        (fun (p : Σ i : n, Quiver.Path i i) => p.2.length)) = 1) := by
  sorry

/-- If a nonnegative matrix is irreducible, then every entry is eventually positive along some
subsequence of powers. -/
lemma Matrix.IsIrreducible.eventually_pos_pow_subseq
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    ∃ (f : ℕ → ℕ) (hf : StrictMono f),
      ∀ i j, ∀ᶠ k in atTop, 0 < (A ^ f k) i j := by
  sorry

/-- If a nonnegative matrix has a strongly connected quiver, then its powers grow without
introducing zeros in new positions. -/
lemma Matrix.toQuiver_stronglyConnected_monotone_support
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R}
    (hA : ∀ i j, 0 ≤ A i j)
    (h_conn : Quiver.IsSStronglyConnected (Matrix.toQuiver A)) :
    ∀ k ≥ 1,
      {ij : n × n | 0 < (A ^ k) ij.1 ij.2} ⊆
      {ij : n × n | 0 < (A ^ (k + 1)) ij.1 ij.2} := by
  sorry

/-- In a strongly connected quiver on a finite type, there is a path between any two vertices of
length bounded by the cardinality. -/
lemma Quiver.IsSStronglyConnected.exists_path_bounded_length
    {V : Type*} [Quiver V] [Fintype V]
    (h : Quiver.IsSStronglyConnected V) :
    ∀ v w : V, ∃ p : Quiver.Path v w, p.length ≤ Fintype.card V := by
  sorry

/-- In a strongly connected finite quiver, there is a simple cycle through any vertex whose
length is at most the cardinality. -/
lemma Quiver.IsSStronglyConnected.exists_simple_cycle_through
    {V : Type*} [Quiver V] [Fintype V]
    (h : Quiver.IsSStronglyConnected V) (v : V) :
    ∃ p : Quiver.Path v v, 0 < p.length ∧
      (∀ q : Quiver.Path v v, q.length < p.length → q = Quiver.Path.nil) ∧
      p.length ≤ Fintype.card V := by
  sorry

/-- The number of strongly connected components of the quiver associated with a matrix equals the
number of strongly connected components of its transpose. -/
lemma Matrix.toQuiver_scc_card_eq_transpose
    {n R : Type*} [Ring R] [LinearOrder R] [Fintype n]
    (A : Matrix n n R) :
    Fintype.card (Quiver.ConnectedComponent (Matrix.toQuiver A)) =
    Fintype.card (Quiver.ConnectedComponent (Matrix.toQuiver Aᵀ)) := by
  sorry

/-- If a nonnegative matrix is not irreducible, then there exists a nontrivial partition of the
indices such that some block below the diagonal is zero. -/
lemma Matrix.not_isIrreducible_exists_zero_block_below_diag
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R}
    (hA : ∀ i j, 0 ≤ A i j)
    (h_not : ¬ A.IsIrreducible) :
    ∃ (s : Finset n), s.Nonempty ∧ s.card < Fintype.card n ∧
      ∀ i ∈ s, ∀ j ∉ s, A j i = 0 := by
  sorry

/-- If a nonnegative matrix is irreducible, then for any nonempty proper subset of indices, there
exists a positive entry from outside the subset to inside. -/
lemma Matrix.IsIrreducible.exists_pos_entry_crossing_subset
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R} (h : A.IsIrreducible)
    (s : Finset n) (hs₁ : s.Nonempty) (hs₂ : s.card < Fintype.card n) :
    ∃ i ∈ s, ∃ j ∉ s, 0 < A j i := by
  sorry

/-- In a primitive matrix, the set of lengths of cycles through any vertex generates the full
semigroup `ℕ` from some point on. -/
lemma Matrix.IsPrimitive.cycle_lengths_cofinite
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsPrimitive) (i : n) :
    ∃ N, ∀ k ≥ N, ∃ p : Quiver.Path i i, p.length = k := by
  sorry

/-- For an irreducible matrix, cycle lengths through any vertex lie in an arithmetic progression
with difference equal to the period. -/
lemma Matrix.IsIrreducible.cycle_lengths_arithProg
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : A.IsIrreducible) (i : n) :
    ∃ d ≥ 1, ∃ N, ∀ k ≥ N, ∃ p : Quiver.Path i i, p.length = d * k := by
  sorry

/-- A primitive matrix over `ℚ` has a rational eigenvector with positive entries corresponding to
its spectral radius. -/
lemma Matrix.IsPrimitive.exists_pos_eigenvector_spectralRadius_rat
    {n : Type*} {A : Matrix n n ℚ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ v : n → ℚ, (∀ i, 0 < v i) ∧
      A.mulVec v = (Matrix.spectralRadius A) • v := by
  sorry

/-- If a primitive matrix acts on a nonnegative vector, then sufficiently high powers send it to a
strictly positive vector. -/
lemma Matrix.IsPrimitive.iterate_vec_pos
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A)
    {x : n → R} (hx_nonneg : ∀ i, 0 ≤ x i) (hx_ne : ∃ i, x i ≠ 0) :
    ∃ N, ∀ k ≥ N, ∀ i, 0 < (A ^ k).mulVec x i := by
  sorry

/-- For a primitive matrix, the leading eigenvector has strictly positive coordinates, and any
other eigenvector with nonnegative entries must be a multiple of it. -/
lemma Matrix.IsPrimitive.unique_pos_eigenvector
    {n R : Type*} [IsROrC R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R} (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ (Real.part (A i j))) :
    ∃ v : n → R, (∀ i, 0 < Real.part (v i)) ∧
      (∀ w : n → R,
          (∀ i, 0 ≤ Real.part (w i)) →
          ∃ λ : R, w = λ • v) := by
  sorry

/-- In a strongly connected finite quiver, removing any vertex leaves a quiver that is still
weakly connected (undirected sense). -/
lemma Quiver.IsSStronglyConnected.connected_after_remove_vertex
    {V : Type*} [Quiver V] [Fintype V] [DecidableEq V]
    (h : Quiver.IsSStronglyConnected V) (v : V) :
    ∀ w₁ w₂ : {w // w ≠ v},
      Nonempty (Quiver.Path w₁ w₂) ∨ Nonempty (Quiver.Path w₂ w₁) := by
  sorry

/-- If every row of a nonnegative matrix has at least one positive entry and the matrix is
irreducible, then a sufficiently large power is strictly positive. -/
lemma Matrix.IsIrreducible.exists_pow_pos_of_row_pos
    {n R : Type*} [LinearOrderedRing R]
    [Fintype n] [DecidableEq n] [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R}
    (h_irr : A.IsIrreducible)
    (hrow : ∀ i, ∃ j, 0 < A i j) :
    ∃ k > 0, ∀ i j, 0 < (A ^ k) i j := by
  sorry

/-- If every column of a nonnegative matrix has at least one positive entry and the matrix is
irreducible, then a sufficiently large power is strictly positive. -/
lemma Matrix.IsIrreducible.exists_pow_pos_of_col_pos
    {n R : Type*} [LinearOrderedRing R]
    [Fintype n] [DecidableEq n] [IsOrderedRing R] [PosMulStrictMono R] [Nontrivial R]
    {A : Matrix n n R}
    (h_irr : A.IsIrreducible)
    (hcol : ∀ j, ∃ i, 0 < A i j) :
    ∃ k > 0, ∀ i j, 0 < (A ^ k) i j := by
  sorry

/-- A nonnegative irreducible matrix admits a positive left eigenvector for the spectral radius. -/
lemma Matrix.IsIrreducible.exists_pos_left_eigenvector_spectralRadius
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsIrreducible A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ v : n → ℝ, (∀ i, 0 < v i) ∧
      Matrix.vecMul v A = (Matrix.spectralRadius A) • v := by
  sorry

/-- For an irreducible nonnegative matrix, the spectral radius is strictly positive. -/
lemma Matrix.IsIrreducible.spectralRadius_pos
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsIrreducible A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    0 < Matrix.spectralRadius A := by
  sorry

/-- For a nonnegative primitive matrix, the spectral radius is the limit of the root of the norm
of powers. -/
lemma Matrix.IsPrimitive.tendsto_root_norm_pow_spectralRadius
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n] [NormedRing (Matrix n n ℝ)]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    Tendsto (fun k : ℕ => ∥A ^ k∥ ^ (1 / (k + 1 : ℝ))) atTop
      (𝓝 (Matrix.spectralRadius A)) := by
  sorry

/-- The support of a power of a nonnegative matrix is closed under path composition in its quiver. -/
lemma Matrix.pow_support_closed_under_paths
    {n R : Type*} [LinearOrderedRing R] [Fintype n] [DecidableEq n]
    {A : Matrix n n R}
    (h_nonneg : ∀ i j, 0 ≤ A i j)
    (k : ℕ) :
    ∀ {i j l}, 0 < (A ^ k) i j →
      0 < (A ^ k) j l →
      0 < (A ^ (2 * k)) i l := by
  sorry

/-- For a nonnegative matrix, the set of indices reachable from a fixed index is closed under
paths in the associated quiver. -/
lemma Matrix.toQuiver_reachable_closed
    {n R : Type*} [Ring R] [LinearOrder R]
    (A : Matrix n n R) (i : n) :
    ∀ j k, Nonempty (Quiver.Path i j) →
      Nonempty (Quiver.Path j k) →
      Nonempty (Quiver.Path i k) := by
  sorry

/-- For a nonnegative irreducible matrix, the associated quiver has a unique strongly connected
component. -/
lemma Matrix.IsIrreducible.unique_stronglyConnectedComponent
    {n R : Type*} [Ring R] [LinearOrder R] [Fintype n]
    {A : Matrix n n R} (h : A.IsIrreducible) :
    ∀ v w : Quiver.ConnectedComponent (Matrix.toQuiver A), v = w := by
  sorry

/-- For a primitive nonnegative matrix, the minimal polynomial has a single root of maximal
modulus. -/
lemma Matrix.IsPrimitive.minpoly_unique_max_root
    {n : Type*} {A : Matrix n n ℂ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ (Complex.re (A i j))) :
    ∃ r : ℂ, IsRoot A.minpoly r ∧
      (∀ s, IsRoot A.minpoly s → Complex.abs s ≤ Complex.abs r) ∧
      (∀ s, IsRoot A.minpoly s → Complex.abs s = Complex.abs r → s = r) := by
  sorry

/-- For a primitive nonnegative matrix, the eigenvalue of maximal modulus is real. -/
lemma Matrix.IsPrimitive.max_eigenvalue_real
    {n : Type*} {A : Matrix n n ℂ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ (Complex.re (A i j))) :
    ∃ r : ℝ, Matrix.spectralRadius A = r := by
  sorry

/-- For a primitive nonnegative matrix, the normalized powers converge entrywise. -/
lemma Matrix.IsPrimitive.entrywise_limit_pow
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ B : Matrix n n ℝ,
      (∀ i j, 0 ≤ B i j) ∧
      Tendsto (fun k : ℕ => (A ^ k) / (Matrix.spectralRadius A) ^ k) atTop (𝓝 B) := by
  sorry

/-- For a primitive nonnegative matrix, the left and right Perron-Frobenius eigenvectors can be
normalized to define a stationary distribution. -/
lemma Matrix.IsPrimitive.exists_stationary_dist
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ π : n → ℝ, (∀ i, 0 < π i) ∧ (∑ i, π i = 1) ∧
      Matrix.vecMul π A = π := by
  sorry

/-- For a primitive stochastic matrix, there is a unique stationary distribution. -/
lemma Matrix.IsPrimitive.unique_stationary_dist
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_stoch : ∀ i, ∑ j, A i j = 1 ∧ ∀ j, 0 ≤ A i j) :
    ∃! π : n → ℝ, (∀ i, 0 ≤ π i) ∧ (∑ i, π i = 1) ∧ Matrix.vecMul π A = π := by
  sorry

/-- For a primitive nonnegative matrix, the logarithm of the norm of powers is asymptotically
linear in the exponent with slope the logarithm of the spectral radius. -/
lemma Matrix.IsPrimitive.asymptotics_log_norm_pow
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    IsBigOWith 1 atTop
      (fun k : ℕ => Real.log ∥A ^ k∥)
      (fun k : ℕ => (k : ℝ) * Real.log (Matrix.spectralRadius A)) := by
  sorry

/-- For a primitive nonnegative matrix, the normalized logarithm of entries of powers converges to
the same constant equal to the logarithm of the spectral radius. -/
lemma Matrix.IsPrimitive.entrywise_log_asymptotics
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsPrimitive A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∀ i j,
      Tendsto (fun k : ℕ => Real.log ((A ^ k) i j) / (k : ℝ)) atTop
        (𝓝 (Real.log (Matrix.spectralRadius A))) := by
  sorry

/-- For an irreducible nonnegative matrix, there exists a strictly positive invariant cone for the
associated linear map. -/
lemma Matrix.IsIrreducible.exists_invariant_positive_cone
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsIrreducible A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ C : Set (n → ℝ),
      (∀ x ∈ C, ∀ i, 0 ≤ x i) ∧
      (∃ x ∈ C, ∀ i, 0 < x i) ∧
      ∀ x ∈ C, A.mulVec x ∈ C := by
  sorry

/-- For an irreducible nonnegative matrix, the projective action on the positive cone is
topologically transitive. -/
lemma Matrix.IsIrreducible.projective_action_topologically_transitive
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsIrreducible A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∀ U V : Set (n → ℝ),
      IsOpen U → IsOpen V →
      (∃ x, x ∈ U ∧ ∀ i, 0 < x i) →
      (∃ y, y ∈ V ∧ ∀ i, 0 < y i) →
      ∃ k, ∃ x ∈ U, A ^ k |>.mulVec x ∈ V := by
  sorry