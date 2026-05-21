import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open Metric
open scoped RealInnerProductSpace

lemma EuclideanSpace.sphere_zero_eq_inner
    {n : Type*} [Fintype n]
    (r : ℝ) (hr : 0 ≤ r) :
    sphere (0 : EuclideanSpace ℝ n) r =
      {x : EuclideanSpace ℝ n | inner ℝ x x = r ^ 2} := by
  ext x
  simp only [Set.mem_setOf_eq, Metric.mem_sphere]
  constructor
  · -- Assume x is in the sphere, prove inner ℝ x x = r ^ 2
    intro h_eq
    have h4 : dist (0 : EuclideanSpace ℝ n) x = r := by
      simpa using h_eq
    have h5 : dist (0 : EuclideanSpace ℝ n) x = ‖x‖ := by
      simp [dist_eq_norm]
    have h6 : ‖x‖ = r := by
      linarith [h4, h5]
    have h7 : inner ℝ x x = (↑(‖x‖) : ℝ) ^ 2 := by
      have h9 : inner ℝ x x = (↑(‖x‖) : ℝ) * (↑(‖x‖) : ℝ) := by
        have h10 : (↑(‖x‖) : ℝ) * (↑(‖x‖) : ℝ) = inner ℝ x x := by
          rw [← real_inner_self_eq_norm_mul_norm]
          all_goals
            try simp
        linarith
      calc
        inner ℝ x x = (↑(‖x‖) : ℝ) * (↑(‖x‖) : ℝ) := by rw [h9]
        _ = (↑(‖x‖) : ℝ) ^ 2 := by ring
    rw [h7]
    rw [h6]
  · -- Assume inner ℝ x x = r ^ 2, prove x is in the sphere
    intro h_eq
    have h8 : inner ℝ x x = (↑(‖x‖) : ℝ) ^ 2 := by
      have h9 : inner ℝ x x = (↑(‖x‖) : ℝ) * (↑(‖x‖) : ℝ) := by
        have h10 : (↑(‖x‖) : ℝ) * (↑(‖x‖) : ℝ) = inner ℝ x x := by
          rw [← real_inner_self_eq_norm_mul_norm]
          all_goals
            try simp
        linarith
      calc
        inner ℝ x x = (↑(‖x‖) : ℝ) * (↑(‖x‖) : ℝ) := by rw [h9]
        _ = (↑(‖x‖) : ℝ) ^ 2 := by ring
    have h9 : (↑(‖x‖) : ℝ) ^ 2 = r ^ 2 := by
      linarith [h_eq, h8]
    have h10 : ‖x‖ ≥ 0 := by
      apply norm_nonneg
    have h11 : r ≥ 0 := by linarith
    have h12 : ‖x‖ = r := by
      nlinarith
    have h13 : dist (0 : EuclideanSpace ℝ n) x = ‖x‖ := by
      simp [dist_eq_norm]
    have h14 : dist (0 : EuclideanSpace ℝ n) x = r := by
      rw [h13]
      linarith [h12]
    simpa using h14
