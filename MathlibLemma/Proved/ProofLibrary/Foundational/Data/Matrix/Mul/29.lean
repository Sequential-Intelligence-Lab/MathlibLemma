import Mathlib

open scoped BigOperators

lemma dotProduct_sub_right [Fintype m] [NonUnitalNonAssocRing α]
    (u v w : m → α) :
    u ⬝ᵥ (v - w) = u ⬝ᵥ v - u ⬝ᵥ w := by
  classical
  simp [dotProduct, Pi.sub_def, mul_sub, Finset.sum_sub_distrib]
