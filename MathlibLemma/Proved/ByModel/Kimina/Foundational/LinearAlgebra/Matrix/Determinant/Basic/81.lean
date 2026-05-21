import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/

/-- Determinant of real skew-symmetric odd-dimensional matrix is zero. -/
lemma Matrix.det_skewSymmetric_odd
    {n : ℕ} (hodd : Odd n)
    (A : Matrix (Fin n) (Fin n) ℝ)
    (hA : Matrix.transpose A = -A) :
    Matrix.det A = 0 := by
  have h1 : n % 2 = 1 := by
    rcases hodd with ⟨k, hk⟩
    omega
  have h2 : Matrix.det (Matrix.transpose A) = Matrix.det A := by 
    simp [Matrix.det_transpose]
  have h4 : Matrix.det (Matrix.transpose A) = Matrix.det (-A) := by 
    rw [hA]
  have h5 : Matrix.det A = Matrix.det (-A) := by
    linarith [h2, h4]
  have h6 : Matrix.det (-A) = (-1 : ℝ) ^ n * Matrix.det A := by
    have h7 : Matrix.det (-A) = (-1 : ℝ) ^ n * Matrix.det A := by
      have h8 : Matrix.det (-A) = Matrix.det ((-1 : ℝ) • A) := by
        simp
      rw [h8]
      have h9 : Matrix.det ((-1 : ℝ) • A) = (-1 : ℝ) ^ n * Matrix.det A := by
        rw [Matrix.det_smul]
        all_goals simp
      exact h9
    exact h7
  rw [h6] at h5
  have h7 : (-1 : ℝ) ^ n = -1 := by
    have h8 : n % 2 = 1 := h1
    have h9 : ∃ k : ℕ, n = 2 * k + 1 := by 
      refine' ⟨(n - 1) / 2, by omega⟩
    rcases h9 with ⟨k, hk⟩
    rw [hk]
    have h10 : (-1 : ℝ) ^ (2 * k + 1 : ℕ) = -1 := by
      have h11 : ∀ (m : ℕ), (-1 : ℝ) ^ (2 * m + 1 : ℕ) = -1 := by
        intro m
        have h13 : (-1 : ℝ) ^ (2 * m + 1 : ℕ) = -1 := by
          have h14 : (-1 : ℝ) ^ (2 * m + 1 : ℕ) = (-1 : ℝ) ^ (1 : ℕ) * (-1 : ℝ) ^ (2 * m : ℕ) := by 
            rw [← pow_add]
            ring_nf
          have h15 : (-1 : ℝ) ^ (1 : ℕ) = -1 := by norm_num
          have h16 : (-1 : ℝ) ^ (2 * m : ℕ) = 1 := by
            have h17 : ∀ (k : ℕ), (-1 : ℝ) ^ (2 * k : ℕ) = 1 := by
              intro k
              induction k with
              | zero => norm_num
              | succ k ih =>
                simp [pow_succ, pow_mul] at ih ⊢
                all_goals nlinarith
            specialize h17 m
            simpa using h17
          rw [h14, h15, h16]
          all_goals norm_num
        exact h13
      apply h11 k
    simpa using h10
  rw [h7] at h5
  have h8 : Matrix.det A = 0 := by
    linarith
  exact h8