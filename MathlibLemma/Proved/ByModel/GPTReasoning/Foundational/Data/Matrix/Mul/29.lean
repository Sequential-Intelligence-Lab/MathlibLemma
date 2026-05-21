import Mathlib

lemma dotProduct_sub_right [Fintype m] [NonUnitalNonAssocRing α]
    (u v w : m → α) :
    u ⬝ᵥ (v - w) = u ⬝ᵥ v - u ⬝ᵥ w := by
  classical
  -- Unfold the definition of dotProduct
  unfold dotProduct
  -- Use distributivity and linearity of the sum over subtraction
  simpa [mul_sub, Finset.sum_sub_distrib]