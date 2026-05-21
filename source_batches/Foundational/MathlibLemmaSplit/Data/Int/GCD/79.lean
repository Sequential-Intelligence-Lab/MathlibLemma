import Mathlib

lemma Int.gcdB_eq_of_mul_eq_gcd {x y b : ℤ}
    (h : (Int.gcd x y : ℤ) = x * Int.gcdA x y + y * b) :
    b = Int.gcdB x y := by
  sorry
