import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma EuclideanSpace.norm_eq_zero_iff {𝕜 : Type*} [RCLike 𝕜]
    {n : Type*} [Fintype n] (x : EuclideanSpace 𝕜 n) :
    ‖x‖ = 0 ↔ x = 0 := by
  have h1 : ‖x‖ = 0 ↔ (∑ i : n, ‖x i‖ ^ 2) = 0 := by
    constructor
    · intro h
      have h2 : ‖x‖ = Real.sqrt (∑ i : n, ‖x i‖ ^ 2) := by
        simp [EuclideanSpace.norm_eq, Real.norm_eq_abs, sq_abs]
        <;>
        simp_all [Real.sqrt_eq_iff_sq_eq]
        <;>
        ring_nf
        <;>
        simp_all [Real.sqrt_eq_iff_sq_eq]
        <;>
        positivity
      rw [h2] at h
      have h3 : Real.sqrt (∑ i : n, ‖x i‖ ^ 2) = 0 := h
      have h4 : (∑ i : n, ‖x i‖ ^ 2 : ℝ) = 0 := by
        have h5 : Real.sqrt (∑ i : n, ‖x i‖ ^ 2) = 0 := h3
        have h6 : (∑ i : n, ‖x i‖ ^ 2 : ℝ) ≥ 0 := by positivity
        have h7 : Real.sqrt (∑ i : n, ‖x i‖ ^ 2) = 0 := h5
        have h8 : (∑ i : n, ‖x i‖ ^ 2 : ℝ) = 0 := by
          rw [Real.sqrt_eq_zero'] at h7 <;> linarith
        exact h8
      exact_mod_cast h4
    · intro h
      have h2 : ‖x‖ = Real.sqrt (∑ i : n, ‖x i‖ ^ 2) := by
        simp [EuclideanSpace.norm_eq, Real.norm_eq_abs, sq_abs]
        <;>
        simp_all [Real.sqrt_eq_iff_sq_eq]
        <;>
        ring_nf
        <;>
        simp_all [Real.sqrt_eq_iff_sq_eq]
        <;>
        positivity
      rw [h2]
      have h3 : (∑ i : n, ‖x i‖ ^ 2 : ℝ) = 0 := by exact_mod_cast h
      have h4 : Real.sqrt (∑ i : n, ‖x i‖ ^ 2) = 0 := by
        rw [h3]
        simp [Real.sqrt_eq_zero']
      exact h4
  
  have h2 : (∑ i : n, ‖x i‖ ^ 2) = 0 ↔ x = 0 := by
    constructor
    · intro h
      -- We need to show that if the sum of squares is zero, then x is the zero vector.
      -- Since each term ‖x i‖² is non-negative, their sum being zero implies each term is zero.
      have h3 : ∀ (i : n), ‖x i‖ ^ 2 = 0 := by
        intro i
        have h4 : ∑ i : n, ‖x i‖ ^ 2 = 0 := h
        have h5 : ‖x i‖ ^ 2 ≥ 0 := by positivity
        have h6 : ‖x i‖ ^ 2 ≤ ∑ i : n, ‖x i‖ ^ 2 := by
          exact Finset.single_le_sum (fun j _ => sq_nonneg (‖x j‖)) (Finset.mem_univ i)
        have h7 : ‖x i‖ ^ 2 = 0 := by
          linarith
        exact h7
      -- Now we know that each ‖x i‖² = 0, which implies x i = 0 for all i.
      have h8 : ∀ (i : n), x i = 0 := by
        intro i
        have h9 : ‖x i‖ ^ 2 = 0 := h3 i
        have h10 : ‖x i‖ = 0 := by
          have h11 : ‖x i‖ ≥ 0 := norm_nonneg (x i)
          have h12 : ‖x i‖ ^ 2 = 0 := h9
          nlinarith
        have h13 : x i = 0 := by
          simpa using h10
        exact h13
      -- If x i = 0 for all i, then x is the zero vector.
      ext i
      exact h8 i
    · intro h
      -- If x is the zero vector, then each x i = 0, so ‖x i‖² = 0, and the sum is zero.
      have h3 : x = 0 := h
      have h4 : ∀ (i : n), ‖x i‖ ^ 2 = 0 := by
        intro i
        have h5 : x i = 0 := by
          have h6 : x = 0 := h3
          have h7 : x i = (0 : EuclideanSpace 𝕜 n) i := by rw [h6]
          simpa using h7
        have h6 : ‖x i‖ = 0 := by
          rw [h5]
          simp
        have h7 : ‖x i‖ ^ 2 = 0 := by
          rw [h6]
          simp
        exact h7
      -- The sum of ‖x i‖² is zero because each term is zero.
      calc
        ∑ i : n, ‖x i‖ ^ 2 = ∑ i : n, 0 := by
          apply Finset.sum_congr rfl
          intro i _
          rw [h4 i]
        _ = 0 := by simp
  
  have h3 : ‖x‖ = 0 ↔ x = 0 := by
    rw [h1]
    rw [h2]
  
  exact h3