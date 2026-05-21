import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/- For an irreducible nonnegative matrix, there exists a strictly positive invariant cone for the
associated linear map. -/
theorem Matrix.IsIrreducible.exists_invariant_positive_cone
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsIrreducible A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ C : Set (n → ℝ),
      (∀ x ∈ C, ∀ i, 0 ≤ x i) ∧
      (∃ x ∈ C, ∀ i, 0 < x i) ∧
      ∀ x ∈ C, A.mulVec x ∈ C := by
  use { x | ∀ i, 0 ≤ x i }
  constructor
  · -- Show that all elements in C are non-negative
    intro x hx i
    simpa using hx i
  constructor
  · -- Show that there exists a strictly positive element in C
    use (fun _ => (1 : ℝ))
    constructor
    · -- Show that the vector of all ones is in C
      intro i
      norm_num
    · -- Show that all entries of the vector of all ones are strictly positive
      intro i
      norm_num
  · -- Show that C is invariant under multiplication by A
    intro x hx
    have h1 : ∀ i, 0 ≤ x i := by
      simpa using hx
    have h2 : ∀ i, 0 ≤ (A.mulVec x) i := by
      intro i
      have h3 : (A.mulVec x) i = ∑ j : n, A i j * x j := by
        simp [Matrix.mulVec, dotProduct]
      rw [h3]
      have h4 : ∀ j : n, 0 ≤ A i j * x j := by
        intro j
        have hA : 0 ≤ A i j := h_nonneg i j
        have hxj : 0 ≤ x j := h1 j
        nlinarith
      have h5 : 0 ≤ ∑ j : n, A i j * x j := by
        apply Finset.sum_nonneg
        intro j _
        exact h4 j
      linarith
    simpa using h2