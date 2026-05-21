import Mathlib

lemma Int.gcdB_unique (x y b : ℤ) :
    (Int.gcd x y : ℤ) = x * Int.gcdA x y + y * b → b ≡ Int.gcdB x y [ZMOD (x / Int.gcd x y)] := by
  sorry
