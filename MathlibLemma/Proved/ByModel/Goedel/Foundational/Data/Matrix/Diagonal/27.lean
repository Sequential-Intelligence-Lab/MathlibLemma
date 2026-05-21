import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem diagonal_mul_diagonal
  [Semiring α] [Fintype n] [DecidableEq n]
  (d₁ d₂ : n → α) :
  (Matrix.diagonal d₁ : Matrix n n α) * Matrix.diagonal d₂ =
    Matrix.diagonal (fun i => d₁ i * d₂ i) := by
  have h_main : (Matrix.diagonal d₁ : Matrix n n α) * Matrix.diagonal d₂ = Matrix.diagonal (fun i => d₁ i * d₂ i) := by
    ext i j
    -- We will consider two cases: i = j and i ≠ j.
    by_cases h : i = j
    · -- Case: i = j
      have h₁ : ((Matrix.diagonal d₁ : Matrix n n α) * Matrix.diagonal d₂) i j = d₁ i * d₂ i := by
        calc
          ((Matrix.diagonal d₁ : Matrix n n α) * Matrix.diagonal d₂) i j = ∑ k : n, (Matrix.diagonal d₁ i k) * (Matrix.diagonal d₂ k j) := by
            simp [Matrix.mul_apply]
          _ = ∑ k : n, (if i = k then d₁ i else 0) * (if k = j then d₂ k else 0) := by
            simp [Matrix.diagonal]
          _ = d₁ i * d₂ i := by
            have h₂ : ∑ k : n, (if i = k then d₁ i else 0) * (if k = j then d₂ k else 0) = d₁ i * d₂ i := by
              calc
                ∑ k : n, (if i = k then d₁ i else 0) * (if k = j then d₂ k else 0) = ∑ k : n, if k = i then (d₁ i * d₂ i) else 0 := by
                  apply Finset.sum_congr rfl
                  intro k _
                  by_cases h₃ : k = i <;> by_cases h₄ : k = j <;>
                    simp_all [h, eq_comm, eq_self_iff_true, and_true]
                  <;>
                  (try { contradiction }) <;>
                  (try { simp_all [h, eq_comm] }) <;>
                  (try { ring })
                _ = d₁ i * d₂ i := by
                  simp [Finset.sum_ite_eq', Finset.mem_univ]
                  <;>
                  simp_all [h]
                  <;>
                  aesop
            rw [h₂]
          _ = d₁ i * d₂ i := by rfl
      have h₂ : (Matrix.diagonal (fun i => d₁ i * d₂ i) : Matrix n n α) i j = d₁ i * d₂ i := by
        calc
          (Matrix.diagonal (fun i => d₁ i * d₂ i) : Matrix n n α) i j = if i = j then (fun i => d₁ i * d₂ i) i else 0 := by
            simp [Matrix.diagonal]
          _ = if i = j then d₁ i * d₂ i else 0 := by simp
          _ = d₁ i * d₂ i := by
            simp [h]
          _ = d₁ i * d₂ i := by rfl
      -- Combine the two results to show equality
      rw [h₁, h₂]
    · -- Case: i ≠ j
      have h₁ : ((Matrix.diagonal d₁ : Matrix n n α) * Matrix.diagonal d₂) i j = 0 := by
        calc
          ((Matrix.diagonal d₁ : Matrix n n α) * Matrix.diagonal d₂) i j = ∑ k : n, (Matrix.diagonal d₁ i k) * (Matrix.diagonal d₂ k j) := by
            simp [Matrix.mul_apply]
          _ = ∑ k : n, (if i = k then d₁ i else 0) * (if k = j then d₂ k else 0) := by
            simp [Matrix.diagonal]
          _ = 0 := by
            -- For each k, the term is 0 because either i ≠ k or k ≠ j
            have h₂ : ∀ k : n, (if i = k then d₁ i else 0) * (if k = j then d₂ k else 0) = 0 := by
              intro k
              by_cases h₃ : i = k <;> by_cases h₄ : k = j <;>
                simp_all [h, eq_comm, eq_self_iff_true, and_true]
              <;>
              (try { contradiction }) <;>
              (try { simp_all [h, eq_comm] }) <;>
              (try { ring })
            calc
              ∑ k : n, (if i = k then d₁ i else 0) * (if k = j then d₂ k else 0) = ∑ k : n, 0 := by
                apply Finset.sum_congr rfl
                intro k _
                rw [h₂ k]
              _ = 0 := by simp
          _ = 0 := by rfl
      have h₂ : (Matrix.diagonal (fun i => d₁ i * d₂ i) : Matrix n n α) i j = 0 := by
        calc
          (Matrix.diagonal (fun i => d₁ i * d₂ i) : Matrix n n α) i j = if i = j then (fun i => d₁ i * d₂ i) i else 0 := by
            simp [Matrix.diagonal]
          _ = if i = j then d₁ i * d₂ i else 0 := by simp
          _ = 0 := by
            simp [h]
          _ = 0 := by rfl
      -- Combine the two results to show equality
      rw [h₁, h₂]
  exact h_main