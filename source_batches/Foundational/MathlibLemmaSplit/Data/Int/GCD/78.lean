import Mathlib

lemma Int.gcdA_eq_of_mul_eq_gcd {x y a : ℤ}
    (h : (Int.gcd x y : ℤ) = x * a + y * Int.gcdB x y) :
    a = Int.gcdA x y := by
  sorry
