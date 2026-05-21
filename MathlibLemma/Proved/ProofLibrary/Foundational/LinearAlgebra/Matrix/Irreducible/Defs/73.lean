import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.IsIrreducible.exists_invariant_positive_cone
    {n : Type*} {A : Matrix n n ℝ}
    [Fintype n] [DecidableEq n]
    (h : Matrix.IsIrreducible A)
    (h_nonneg : ∀ i j, 0 ≤ A i j) :
    ∃ C : Set (n → ℝ),
      (∀ x ∈ C, ∀ i, 0 ≤ x i) ∧
      (∃ x ∈ C, ∀ i, 0 < x i) ∧
      ∀ x ∈ C, A.mulVec x ∈ C := by
  have h_main : ∃ (C : Set (n → ℝ)), (∀ x ∈ C, ∀ i, 0 ≤ x i) ∧ (∃ x ∈ C, ∀ i, 0 < x i) ∧ ∀ x ∈ C, A.mulVec x ∈ C := by
    use {x : n → ℝ | ∀ i, 0 ≤ x i}
    constructor
    · -- Prove that every x in C is non-negative
      intro x hx i
      exact hx i
    constructor
    · -- Find a strictly positive element in C
      use fun _ => 1
      constructor
      · -- Prove that the constant function 1 is in C
        intro i
        norm_num
      · -- Prove that the constant function 1 is strictly positive
        intro i
        norm_num
    · -- Prove that A.mulVec maps C to C
      intro x hx
      -- Show that each entry of A.mulVec x is non-negative
      have h₁ : ∀ i, 0 ≤ (A.mulVec x) i := by
        intro i
        have h₂ : (A.mulVec x) i = ∑ j : n, A i j * x j := rfl
        rw [h₂]
        -- Use the fact that A i j ≥ 0 and x j ≥ 0 to show the sum is non-negative
        have h₃ : ∀ j : n, 0 ≤ A i j * x j := by
          intro j
          have h₄ : 0 ≤ A i j := h_nonneg i j
          have h₅ : 0 ≤ x j := hx j
          nlinarith
        -- Sum of non-negative terms is non-negative
        exact Finset.sum_nonneg (fun j _ => h₃ j)
      -- Conclude that A.mulVec x is in C
      exact h₁
  -- Obtain the cone C from h_main
  exact h_main
