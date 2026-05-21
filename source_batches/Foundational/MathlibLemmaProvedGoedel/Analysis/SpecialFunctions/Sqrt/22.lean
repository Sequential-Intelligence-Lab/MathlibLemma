import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma sqrt_pow (x : ℝ) (n : ℕ) (hx : 0 ≤ x) :
    √(x ^ (2 * n)) = x ^ n := by
  have h₁ : x ^ (2 * n) = (x ^ n) ^ 2 := by
    have h₁₁ : x ^ (2 * n) = x ^ (n + n) := by
      ring_nf
    rw [h₁₁]
    have h₁₂ : x ^ (n + n) = x ^ n * x ^ n := by
      rw [pow_add]
    rw [h₁₂]
    ring_nf
  
  have h₂ : 0 ≤ x ^ n := by
    exact pow_nonneg hx n
  
  have h₃ : √(x ^ (2 * n)) = x ^ n := by
    rw [h₁]
    rw [Real.sqrt_sq (by positivity)]
    <;>
    (try norm_num) <;>
    (try ring_nf) <;>
    (try nlinarith) <;>
    (try positivity)
  
  rw [h₃]