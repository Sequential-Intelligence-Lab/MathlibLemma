import Mathlib

lemma Int.gcd_mul_self_left (a b : ℤ) :
    (Int.gcd (a * b) a : ℤ) = |a| := by
  -- Use commutativity of gcd and multiplication to match the existing lemma
  simpa [Int.gcd_comm, mul_comm] using
    (Int.gcd_mul_self_right a b : (Int.gcd a (b * a) : ℤ) = |a|)
