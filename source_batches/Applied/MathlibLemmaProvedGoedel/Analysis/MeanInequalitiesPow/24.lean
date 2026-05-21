import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.inf_le_arith_mean
    (w z : ι → ℝ) (hs : s.Nonempty)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hw' : ∑ i ∈ s, w i = 1)
    (hz : ∀ i ∈ s, 0 ≤ z i) :
    s.inf' hs z ≤ ∑ i ∈ s, w i * z i := by
  have h_step1 : ∀ i ∈ s, s.inf' hs z ≤ z i := by
    intro i hi
    -- Use the property of the infimum that it is less than or equal to any element in the set.
    have h₁ : s.inf' hs z ≤ z i := by
      apply Finset.inf'_le
      <;> aesop
    exact h₁
  
  have h_step2 : ∀ i ∈ s, s.inf' hs z * w i ≤ w i * z i := by
    intro i hi
    have h₁ : s.inf' hs z ≤ z i := h_step1 i hi
    have h₂ : 0 ≤ w i := hw i hi
    have h₃ : s.inf' hs z * w i ≤ z i * w i := by
      -- Multiply both sides of the inequality by `w i`, which is non-negative
      nlinarith
    -- Use the commutativity of multiplication to get the desired form
    have h₄ : z i * w i = w i * z i := by ring
    linarith
  
  have h_step3 : (∑ i ∈ s, s.inf' hs z * w i) ≤ ∑ i ∈ s, w i * z i := by
    apply Finset.sum_le_sum
    intro i hi
    exact h_step2 i hi
  
  have h_step4 : (∑ i ∈ s, s.inf' hs z * w i) = s.inf' hs z * ∑ i ∈ s, w i := by
    calc
      (∑ i ∈ s, s.inf' hs z * w i) = ∑ i ∈ s, (s.inf' hs z * w i) := by rfl
      _ = s.inf' hs z * ∑ i ∈ s, w i := by
        rw [Finset.mul_sum]
        <;>
        simp [mul_assoc, mul_comm, mul_left_comm]
  
  have h_step5 : s.inf' hs z * ∑ i ∈ s, w i ≤ ∑ i ∈ s, w i * z i := by
    calc
      s.inf' hs z * ∑ i ∈ s, w i = ∑ i ∈ s, s.inf' hs z * w i := by
        rw [h_step4]
      _ ≤ ∑ i ∈ s, w i * z i := h_step3
  
  have h_step6 : s.inf' hs z * 1 ≤ ∑ i ∈ s, w i * z i := by
    have h₁ : s.inf' hs z * ∑ i ∈ s, w i ≤ ∑ i ∈ s, w i * z i := h_step5
    have h₂ : ∑ i ∈ s, w i = 1 := hw'
    have h₃ : s.inf' hs z * ∑ i ∈ s, w i = s.inf' hs z * 1 := by rw [h₂]
    linarith
  
  have h_step7 : s.inf' hs z ≤ ∑ i ∈ s, w i * z i := by
    have h₁ : s.inf' hs z * 1 ≤ ∑ i ∈ s, w i * z i := h_step6
    have h₂ : s.inf' hs z * 1 = s.inf' hs z := by ring
    linarith
  
  exact h_step7