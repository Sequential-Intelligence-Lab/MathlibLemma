import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.sum_arith_mean_pow_le_l2_norm_sq
    (w z : ι → ℝ) (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1) :
    (∑ i ∈ s, w i * z i) ^ 2 ≤ ∑ i ∈ s, w i * (z i) ^ 2 := by
  have h_sum_sq_nonneg : 0 ≤ ∑ i ∈ s, w i * (z i - ∑ j ∈ s, w j * z j) ^ 2 := by
    apply Finset.sum_nonneg
    intro i hi
    have h₁ : 0 ≤ w i := hw i hi
    have h₂ : 0 ≤ (z i - ∑ j ∈ s, w j * z j) ^ 2 := by nlinarith
    nlinarith
  
  have h_expand_sum : ∑ i ∈ s, w i * (z i - ∑ j ∈ s, w j * z j) ^ 2 = ∑ i ∈ s, w i * (z i) ^ 2 - (∑ i ∈ s, w i * z i) ^ 2 := by
    calc
      _ = ∑ i ∈ s, w i * (z i - ∑ j ∈ s, w j * z j) ^ 2 := rfl
      _ = ∑ i ∈ s, (w i * (z i ^ 2 - 2 * z i * (∑ j ∈ s, w j * z j) + (∑ j ∈ s, w j * z j) ^ 2)) := by
        apply Finset.sum_congr rfl
        intro i hi
        have h₁ : (z i - ∑ j ∈ s, w j * z j) ^ 2 = z i ^ 2 - 2 * z i * (∑ j ∈ s, w j * z j) + (∑ j ∈ s, w j * z j) ^ 2 := by
          ring
        rw [h₁]
        <;> ring
      _ = ∑ i ∈ s, (w i * z i ^ 2 - 2 * w i * z i * (∑ j ∈ s, w j * z j) + w i * (∑ j ∈ s, w j * z j) ^ 2) := by
        apply Finset.sum_congr rfl
        intro i hi
        ring
      _ = (∑ i ∈ s, w i * z i ^ 2) - 2 * (∑ i ∈ s, w i * z i) * (∑ j ∈ s, w j * z j) + (∑ i ∈ s, w i) * (∑ j ∈ s, w j * z j) ^ 2 := by
        calc
          _ = ∑ i ∈ s, (w i * z i ^ 2 - 2 * w i * z i * (∑ j ∈ s, w j * z j) + w i * (∑ j ∈ s, w j * z j) ^ 2) := rfl
          _ = (∑ i ∈ s, (w i * z i ^ 2)) - ∑ i ∈ s, (2 * w i * z i * (∑ j ∈ s, w j * z j)) + ∑ i ∈ s, (w i * (∑ j ∈ s, w j * z j) ^ 2) := by
            simp [Finset.sum_add_distrib, Finset.sum_sub_distrib]
          _ = (∑ i ∈ s, w i * z i ^ 2) - 2 * (∑ i ∈ s, w i * z i) * (∑ j ∈ s, w j * z j) + ∑ i ∈ s, (w i * (∑ j ∈ s, w j * z j) ^ 2) := by
            have h₂ : ∑ i ∈ s, (2 * w i * z i * (∑ j ∈ s, w j * z j)) = 2 * (∑ i ∈ s, w i * z i) * (∑ j ∈ s, w j * z j) := by
              calc
                _ = ∑ i ∈ s, (2 * w i * z i * (∑ j ∈ s, w j * z j)) := rfl
                _ = 2 * (∑ i ∈ s, w i * z i * (∑ j ∈ s, w j * z j)) := by
                  simp [Finset.mul_sum, Finset.sum_mul, mul_assoc, mul_comm, mul_left_comm]
                  <;>
                  ring_nf
                  <;>
                  simp_all [Finset.sum_mul, Finset.mul_sum, mul_assoc, mul_comm, mul_left_comm]
                  <;>
                  linarith
                _ = 2 * ((∑ i ∈ s, w i * z i) * (∑ j ∈ s, w j * z j)) := by
                  have h₃ : ∑ i ∈ s, w i * z i * (∑ j ∈ s, w j * z j) = (∑ i ∈ s, w i * z i) * (∑ j ∈ s, w j * z j) := by
                    simp [Finset.sum_mul]
                  rw [h₃]
                _ = 2 * (∑ i ∈ s, w i * z i) * (∑ j ∈ s, w j * z j) := by ring
            have h₃ : ∑ i ∈ s, (w i * (∑ j ∈ s, w j * z j) ^ 2) = (∑ i ∈ s, w i) * (∑ j ∈ s, w j * z j) ^ 2 := by
              calc
                _ = ∑ i ∈ s, (w i * (∑ j ∈ s, w j * z j) ^ 2) := rfl
                _ = (∑ i ∈ s, w i) * (∑ j ∈ s, w j * z j) ^ 2 := by
                  simp [Finset.sum_mul]
                  <;>
                  ring_nf
                  <;>
                  simp_all [Finset.sum_mul, Finset.mul_sum, mul_assoc, mul_comm, mul_left_comm]
                  <;>
                  linarith
            rw [h₂, h₃]
            <;>
            ring_nf
            <;>
            simp_all [Finset.sum_mul, Finset.mul_sum, mul_assoc, mul_comm, mul_left_comm]
            <;>
            linarith
          _ = (∑ i ∈ s, w i * z i ^ 2) - 2 * (∑ i ∈ s, w i * z i) * (∑ j ∈ s, w j * z j) + (∑ i ∈ s, w i) * (∑ j ∈ s, w j * z j) ^ 2 := by
            have h₃ : ∑ i ∈ s, (w i * (∑ j ∈ s, w j * z j) ^ 2) = (∑ i ∈ s, w i) * (∑ j ∈ s, w j * z j) ^ 2 := by
              calc
                _ = ∑ i ∈ s, (w i * (∑ j ∈ s, w j * z j) ^ 2) := rfl
                _ = (∑ i ∈ s, w i) * (∑ j ∈ s, w j * z j) ^ 2 := by
                  simp [Finset.sum_mul]
                  <;>
                  ring_nf
                  <;>
                  simp_all [Finset.sum_mul, Finset.mul_sum, mul_assoc, mul_comm, mul_left_comm]
                  <;>
                  linarith
            rw [h₃]
            <;>
            ring_nf
            <;>
            simp_all [Finset.sum_mul, Finset.mul_sum, mul_assoc, mul_comm, mul_left_comm]
            <;>
            linarith
      _ = (∑ i ∈ s, w i * z i ^ 2) - (∑ i ∈ s, w i * z i) ^ 2 := by
        have h₃ : (∑ i ∈ s, w i) = 1 := hw'
        have h₄ : (∑ i ∈ s, w i * z i) = ∑ i ∈ s, w i * z i := rfl
        have h₅ : 2 * (∑ i ∈ s, w i * z i) * (∑ j ∈ s, w j * z j) = 2 * (∑ i ∈ s, w i * z i) ^ 2 := by
          have h₅₁ : (∑ j ∈ s, w j * z j) = ∑ i ∈ s, w i * z i := by
            apply Finset.sum_congr rfl
            <;> intros <;> ring
          rw [h₅₁]
          <;> ring
        have h₆ : (∑ i ∈ s, w i) * (∑ j ∈ s, w j * z j) ^ 2 = (∑ j ∈ s, w j * z j) ^ 2 := by
          rw [h₃]
          <;> ring
        have h₇ : (∑ j ∈ s, w j * z j) ^ 2 = (∑ i ∈ s, w i * z i) ^ 2 := by
          have h₇₁ : (∑ j ∈ s, w j * z j) = ∑ i ∈ s, w i * z i := by
            apply Finset.sum_congr rfl
            <;> intros <;> ring
          rw [h₇₁]
        calc
          (∑ i ∈ s, w i * z i ^ 2) - 2 * (∑ i ∈ s, w i * z i) * (∑ j ∈ s, w j * z j) + (∑ i ∈ s, w i) * (∑ j ∈ s, w j * z j) ^ 2 =
              (∑ i ∈ s, w i * z i ^ 2) - 2 * (∑ i ∈ s, w i * z i) * (∑ j ∈ s, w j * z j) + (∑ j ∈ s, w j * z j) ^ 2 := by
            rw [h₆]
          _ = (∑ i ∈ s, w i * z i ^ 2) - 2 * (∑ i ∈ s, w i * z i) ^ 2 + (∑ i ∈ s, w i * z i) ^ 2 := by
            rw [h₅]
            <;> rw [h₇]
            <;> ring
          _ = (∑ i ∈ s, w i * z i ^ 2) - (∑ i ∈ s, w i * z i) ^ 2 := by ring
  
  have h_main : ∑ i ∈ s, w i * (z i) ^ 2 - (∑ i ∈ s, w i * z i) ^ 2 ≥ 0 := by
    have h₁ : ∑ i ∈ s, w i * (z i - ∑ j ∈ s, w j * z j) ^ 2 = ∑ i ∈ s, w i * (z i) ^ 2 - (∑ i ∈ s, w i * z i) ^ 2 := h_expand_sum
    have h₂ : 0 ≤ ∑ i ∈ s, w i * (z i - ∑ j ∈ s, w j * z j) ^ 2 := h_sum_sq_nonneg
    linarith
  
  have h_final : (∑ i ∈ s, w i * z i) ^ 2 ≤ ∑ i ∈ s, w i * (z i) ^ 2 := by
    have h₁ : ∑ i ∈ s, w i * (z i) ^ 2 - (∑ i ∈ s, w i * z i) ^ 2 ≥ 0 := h_main
    linarith
  
  exact h_final