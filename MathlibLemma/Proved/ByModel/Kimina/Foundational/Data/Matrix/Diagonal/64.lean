import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


variable {n α : Type*}

lemma diag_one_mul [Semiring α] [Fintype n] [DecidableEq n]
    (A : Matrix n n α) :
    Matrix.diag ((1 : Matrix n n α) * A) = Matrix.diag A := by
  ext i
  simp [Matrix.mul_apply, Matrix.one_apply, Matrix.diag]
  all_goals try { 
    have h : ∀ j : n, j ≠ i → (if i = j then 1 else 0 : α) * A j i = 0 := by
      intro j hne
      simp [if_neg (show i ≠ j by tauto)]
    have h2 : (if i = i then 1 else 0 : α) * A i i = A i i := by 
      simp
    rw [Finset.sum_eq_add_sum_diff_singleton (Finset.mem_univ i)]
    rw [h2]
    have h3 : ∑ x ∈ (Finset.univ \ {i}), (if i = x then 1 else 0 : α) * A x i = 0 := by
      apply Finset.sum_eq_zero
      intro j h
      have h4 : j ≠ i := by
        simp at h ⊢
        all_goals tauto
      specialize h j h4
      simpa using h
    rw [h3]
    all_goals simp
  }