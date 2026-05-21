import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Real.rpow_sub_sub {x : ℝ} (hx : 0 < x) (y z : ℝ) :
    x ^ (y - z) = x ^ y / x ^ z := by
  have h1 : x ^ (y - z) = x ^ (y + (-z)) := by
    have h1 : y - z = y + (-z) := by ring
    rw [h1]
    <;>
    simp [hx]
    <;>
    norm_num
  
  have h2 : x ^ (y + (-z)) = x ^ y * x ^ (-z) := by
    have h2 : x ^ (y + (-z)) = x ^ y * x ^ (-z) := by
      -- Use the property of exponents that x^(a + b) = x^a * x^b
      rw [Real.rpow_add hx]
      <;>
      ring_nf
    -- The result follows directly from the property of exponents
    exact h2
  
  have h3 : x ^ (-z) = 1 / x ^ z := by
    have h3 : x ^ (-z) = 1 / x ^ z := by
      -- Use the property of exponents that x^(-a) = 1 / x^a
      rw [show (-z : ℝ) = -(z : ℝ) by ring]
      rw [Real.rpow_neg (le_of_lt hx)]
      <;>
      field_simp [hx.ne']
      <;>
      ring_nf
      <;>
      norm_num
    -- The result follows directly from the property of exponents
    exact h3
  
  have h4 : x ^ (y - z) = x ^ y / x ^ z := by
    calc
      x ^ (y - z) = x ^ (y + (-z)) := h1
      _ = x ^ y * x ^ (-z) := h2
      _ = x ^ y * (1 / x ^ z) := by rw [h3]
      _ = x ^ y / x ^ z := by
        -- Simplify the expression using field operations
        field_simp [hx.ne', Real.rpow_neg_one]
        <;> ring_nf
        <;> field_simp [hx.ne', Real.rpow_neg_one]
        <;> ring_nf
  
  rw [h4]
