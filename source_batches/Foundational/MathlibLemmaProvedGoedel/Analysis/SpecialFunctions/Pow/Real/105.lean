import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_div_natCast (x : ℝ) (y : ℝ) (n : ℕ) :
    x ^ (y / n) = x ^ (y * (n⁻¹ : ℝ)) := by
  have h_main : (y / n : ℝ) = (y * (n⁻¹ : ℝ) : ℝ) := by
    -- Simplify the expression y / n to y * (n : ℝ)⁻¹
    field_simp [Nat.cast_ne_zero]
    <;>
    (try norm_cast) <;>
    (try simp_all [Nat.cast_ne_zero]) <;>
    (try ring_nf) <;>
    (try field_simp [Nat.cast_ne_zero]) <;>
    (try norm_num) <;>
    (try linarith)
    <;>
    simp_all [Nat.cast_ne_zero]
    <;>
    field_simp [Nat.cast_ne_zero]
    <;>
    ring_nf
    <;>
    norm_num
    <;>
    linarith
  
  have h_final : x ^ (y / n) = x ^ (y * (n⁻¹ : ℝ)) := by
    rw [h_main]
    <;>
    simp_all [Real.rpow_def_of_pos]
    <;>
    norm_num
    <;>
    linarith
  
  exact h_final