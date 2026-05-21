import Mathlib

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
  classical
  -- Define the cone of coordinatewise nonnegative vectors
  let C : Set (n → ℝ) := { x | ∀ i, 0 ≤ x i }

  -- 1. Every element of C is coordinatewise nonnegative (tautological)
  have hC_nonneg : ∀ x ∈ C, ∀ i, 0 ≤ x i := by
    intro x hx i
    exact hx i

  -- 2. There exists a strictly positive vector in C: the constant 1 vector
  let x : n → ℝ := fun _ => 1
  have hx_mem : x ∈ C := by
    -- Unfold C and x: goal becomes `∀ i, 0 ≤ (1 : ℝ)`
    intro i
    simp [C, x]
  have hx_pos : ∀ i, 0 < x i := by
    -- Goal: `∀ i, 0 < 1`
    intro i
    simp [x]
  have hC_pos : ∃ x ∈ C, ∀ i, 0 < x i := ⟨x, hx_mem, hx_pos⟩

  -- 3. C is invariant under A.mulVec
  have hC_invariant : ∀ x ∈ C, A.mulVec x ∈ C := by
    intro x hx
    -- hx states coordinatewise nonnegativity of x
    have hx_nonneg : ∀ j, 0 ≤ x j := hx
    -- We must show coordinatewise nonnegativity of A.mulVec x
    intro i
    -- Now show `0 ≤ (A.mulVec x) i`
    have hsum : 0 ≤ ∑ j, A i j * x j := by
      -- Each term in the sum is nonnegative
      refine Finset.sum_nonneg (fun j hj => ?_)
      have hij : 0 ≤ A i j := h_nonneg i j
      have hxj : 0 ≤ x j := hx_nonneg j
      exact mul_nonneg hij hxj
    -- Rewrite `(A.mulVec x) i` as the sum
    simpa [Matrix.mulVec] using hsum

  -- Assemble everything
  refine ⟨C, hC_nonneg, hC_pos, hC_invariant⟩