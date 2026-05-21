import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Matrix

lemma diagonal_nonempty_iff
    [Fintype n] [DecidableEq n] [Zero α]
    {d : n → α} :
    (∃ i, d i ≠ 0) ↔ Matrix.diagonal d ≠ (0 : Matrix n n α) := by
  constructor
  · -- Assume there exists an index i such that d i ≠ 0, prove Matrix.diagonal d ≠ 0
    intro h
    rcases h with ⟨i, hi⟩
    intro h_eq
    have h1 : (Matrix.diagonal d) i i = d i := by
      simp [Matrix.diagonal_apply]
    have h2 : (Matrix.diagonal d) i i = (0 : α) := by
      have h3 : Matrix.diagonal d = (0 : Matrix n n α) := by
        exact_mod_cast h_eq
      rw [h3]
      simp
    rw [h1] at h2
    exfalso
    exact hi (by simpa using h2)
  · -- Assume Matrix.diagonal d ≠ 0, prove ∃ i, d i ≠ 0
    intro h
    by_contra h'
    push_neg at h'
    have h_eq : Matrix.diagonal d = (0 : Matrix n n α) := by
      ext i j
      simp [Matrix.diagonal_apply, h']
    have h1 : Matrix.diagonal d = (0 : Matrix n n α) := by
      exact_mod_cast h_eq
    tauto