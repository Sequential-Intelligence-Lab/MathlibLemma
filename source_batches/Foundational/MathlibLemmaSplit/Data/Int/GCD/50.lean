import Mathlib

lemma Int.gcdA_add_right (x y z : ℤ) :
    Int.gcdA x (y + z * x) = Int.gcdA x y + z * Int.gcdB x y := by
  sorry
