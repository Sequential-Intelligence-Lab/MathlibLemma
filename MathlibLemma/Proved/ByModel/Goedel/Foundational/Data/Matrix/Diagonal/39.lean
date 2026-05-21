import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_block [Zero α]
    (A₁₁ : Matrix m m α) (A₁₂ : Matrix m n α)
    (A₂₁ : Matrix n m α) (A₂₂ : Matrix n n α) :
    (fun i : Sum m n => (Matrix.fromBlocks A₁₁ A₁₂ A₂₁ A₂₂) i i) =
      Sum.elim (fun i => A₁₁ i i) (fun j => A₂₂ j j) := by
  have h_main : (fun i : Sum m n => (Matrix.fromBlocks A₁₁ A₁₂ A₂₁ A₂₂) i i) = Sum.elim (fun i => A₁₁ i i) (fun j => A₂₂ j j) := by
    funext i
    -- Perform case analysis on i : Sum m n
    cases i with
    | inl i' =>
      -- Case: i = inl i', where i' : m
      simp [Matrix.fromBlocks, Sum.elim]
      <;>
      rfl
    | inr j' =>
      -- Case: i = inr j', where j' : n
      simp [Matrix.fromBlocks, Sum.elim]
      <;>
      rfl
  exact h_main