import Mathlib

lemma Int.gcdB_add_left (x y z : ℤ) :
    Int.gcdB (x + z * y) y = Int.gcdB x y + z * Int.gcdA x y := by
  sorry
