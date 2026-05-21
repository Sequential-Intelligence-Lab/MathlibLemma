import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Complex.mem_sphere_iff {c z : ℂ} {r : ℝ} :
    z ∈ Metric.sphere c r ↔ ‖z - c‖ = r :=
by
  have h_forward : z ∈ Metric.sphere c r → ‖z - c‖ = r := by
    intro h
    have h₁ : dist z c = r := by
      simpa [Metric.mem_sphere] using h
    have h₂ : dist z c = ‖z - c‖ := by
      simp [Complex.dist_eq, norm_sub_rev]
      <;>
      simp_all [Complex.norm_eq_abs, Complex.abs, Complex.normSq, Real.sqrt_eq_iff_sq_eq,
        sq_nonneg, add_nonneg, mul_self_nonneg, sub_nonneg]
      <;>
      ring_nf
      <;>
      norm_num
      <;>
      linarith
    rw [h₂] at h₁
    exact h₁
  
  have h_backward : ‖z - c‖ = r → z ∈ Metric.sphere c r := by
    intro h
    have h₁ : dist z c = ‖z - c‖ := by
      simp [Complex.dist_eq, norm_sub_rev]
      <;>
      simp_all [Complex.norm_eq_abs, Complex.abs, Complex.normSq, Real.sqrt_eq_iff_sq_eq,
        sq_nonneg, add_nonneg, mul_self_nonneg, sub_nonneg]
      <;>
      ring_nf
      <;>
      norm_num
      <;>
      linarith
    have h₂ : dist z c = r := by
      rw [h₁]
      exact h
    exact Metric.mem_sphere.mpr h₂
  
  have h_main : z ∈ Metric.sphere c r ↔ ‖z - c‖ = r := by
    constructor
    · -- Prove the forward direction: if z ∈ Metric.sphere c r, then ‖z - c‖ = r
      intro h
      exact h_forward h
    · -- Prove the backward direction: if ‖z - c‖ = r, then z ∈ Metric.sphere c r
      intro h
      exact h_backward h
  
  exact h_main