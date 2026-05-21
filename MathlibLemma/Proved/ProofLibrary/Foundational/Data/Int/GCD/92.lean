import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Int.gcd_mul_left_cancel {a b c : ℤ} (hc : c ≠ 0) :
    Int.gcd (c * a) (c * b) = |c| * Int.gcd a b := by
  have h_main : Int.gcd (c * a) (c * b) = c.natAbs * Int.gcd a b := by
    rw [Int.gcd]
    -- Express the gcd in terms of natural numbers
    <;> simp [Int.natAbs_mul, Nat.gcd_mul_left, Int.gcd]
    <;>
    norm_cast
    <;>
    simp_all [Int.natAbs_mul, Nat.gcd_mul_left]
    <;>
    ring_nf at *
    <;>
    simp_all [Int.natAbs_mul, Nat.gcd_mul_left]
    <;>
    norm_cast
  
  have h_cast : ((c.natAbs : ℤ) : ℤ) = |c| := by
    simp [Int.natAbs_ofNat, Int.cast_ofNat, abs_of_nonneg (by positivity : (0 : ℤ) ≤ c.natAbs)]
    <;>
    cases' le_or_lt 0 c with h h <;> simp_all [abs_of_nonneg, abs_of_neg, Int.natAbs_of_nonneg]
    <;>
    omega
  
  have h_final : (Int.gcd (c * a) (c * b) : ℤ) = |c| * (Int.gcd a b : ℤ) := by
    rw [h_main]
    <;> norm_cast
    <;> simp [h_cast]
    <;>
    (try norm_cast) <;>
    (try simp_all [abs_mul, abs_of_nonneg, Int.natAbs_of_nonneg]) <;>
    (try ring_nf) <;>
    (try norm_cast) <;>
    (try simp_all [abs_mul, abs_of_nonneg, Int.natAbs_of_nonneg]) <;>
    (try omega)
  
  -- Use the fact that the coercion of the gcd to ℤ matches the RHS to conclude the equality
  norm_cast at h_final ⊢
  <;>
  simp_all [abs_mul, abs_of_nonneg, Int.natAbs_of_nonneg]
  <;>
  try omega
  <;>
  try ring_nf at *
  <;>
  try norm_cast at *
  <;>
  try simp_all [abs_mul, abs_of_nonneg, Int.natAbs_of_nonneg]
  <;>
  try omega
