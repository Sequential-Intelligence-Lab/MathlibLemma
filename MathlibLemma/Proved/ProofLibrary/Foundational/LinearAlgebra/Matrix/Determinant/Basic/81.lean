import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Matrix.det_skewSymmetric_odd
    {n : ℕ} (hodd : Odd n)
    (A : Matrix (Fin n) (Fin n) ℝ)
    (hA : Matrix.transpose A = -A) :
    Matrix.det A = 0 := by
  have h_neg_one_pow : ((-1 : ℝ) : ℝ) ^ n = -1 := by
    have h₁ : ∃ k : ℕ, n = 2 * k + 1 := by
      cases' hodd with k hk
      exact ⟨k, by linarith⟩
    obtain ⟨k, rfl⟩ := h₁
    have h₂ : ((-1 : ℝ) : ℝ) ^ (2 * k + 1) = -1 := by
      calc
        ((-1 : ℝ) : ℝ) ^ (2 * k + 1) = ((-1 : ℝ) : ℝ) ^ (2 * k) * (-1 : ℝ) := by
          rw [pow_add, pow_one]
          <;> ring_nf
        _ = (((-1 : ℝ) : ℝ) ^ 2) ^ k * (-1 : ℝ) := by
          rw [pow_mul]
          <;> ring_nf
        _ = (1 : ℝ) ^ k * (-1 : ℝ) := by
          norm_num
        _ = 1 * (-1 : ℝ) := by
          simp [one_pow]
        _ = -1 := by norm_num
    exact h₂
  
  have h_det_neg_A : Matrix.det (-A) = ((-1 : ℝ) : ℝ) ^ n * Matrix.det A := by
    calc
      Matrix.det (-A) = Matrix.det ((-1 : ℝ) • A) := by
        congr 1
        ext i j
        simp [Matrix.neg_apply]
        <;> ring_nf
      _ = ((-1 : ℝ) : ℝ) ^ n * Matrix.det A := by
        rw [Matrix.det_smul]
        <;>
        (try simp [Finset.card_fin]) <;>
        (try ring_nf) <;>
        (try field_simp) <;>
        (try norm_num) <;>
        (try simp_all [pow_mul])
        <;>
        (try ring_nf)
        <;>
        (try linarith)
  
  have h_det_A_eq_neg_det_A : Matrix.det A = -Matrix.det A := by
    have h₁ : Matrix.det A = Matrix.det (Matrix.transpose A) := by
      rw [Matrix.det_transpose]
    have h₂ : Matrix.det (Matrix.transpose A) = Matrix.det (-A) := by
      rw [hA]
    have h₃ : Matrix.det (-A) = ((-1 : ℝ) : ℝ) ^ n * Matrix.det A := h_det_neg_A
    have h₄ : ((-1 : ℝ) : ℝ) ^ n = -1 := h_neg_one_pow
    calc
      Matrix.det A = Matrix.det (Matrix.transpose A) := by rw [h₁]
      _ = Matrix.det (-A) := by rw [h₂]
      _ = ((-1 : ℝ) : ℝ) ^ n * Matrix.det A := by rw [h₃]
      _ = (-1 : ℝ) * Matrix.det A := by rw [h₄] <;> ring
      _ = -Matrix.det A := by ring
  
  have h_final : Matrix.det A = 0 := by
    have h₁ : Matrix.det A = -Matrix.det A := h_det_A_eq_neg_det_A
    have h₂ : Matrix.det A + Matrix.det A = 0 := by linarith
    have h₃ : 2 * Matrix.det A = 0 := by linarith
    have h₄ : Matrix.det A = 0 := by
      have h₅ : (2 : ℝ) ≠ 0 := by norm_num
      apply mul_left_cancel₀ (show (2 : ℝ) ≠ 0 by norm_num)
      linarith
    exact h₄
  
  exact h_final
