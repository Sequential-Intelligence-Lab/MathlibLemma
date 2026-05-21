import Mathlib

lemma dotProduct_fin_two [NonUnitalNonAssocSemiring α] (v w : Fin 2 → α) :
    v ⬝ᵥ w = v 0 * w 0 + v 1 * w 1 := by
  classical
  -- dotProduct is defined as the sum over the index type
  -- and for Fin 2, the sum is just the sum at 0 and 1.
  simpa [dotProduct, Fin.sum_univ_two]
