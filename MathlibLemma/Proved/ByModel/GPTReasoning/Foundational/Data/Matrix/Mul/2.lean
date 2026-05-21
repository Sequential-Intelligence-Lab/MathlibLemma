import Mathlib

lemma dotProduct_fin_two [NonUnitalNonAssocSemiring α] (v w : Fin 2 → α) :
    v ⬝ᵥ w = v 0 * w 0 + v 1 * w 1 := by
  -- Unfold the dot product to a sum over `Fin 2`.
  change ∑ i : Fin 2, v i * w i = v 0 * w 0 + v 1 * w 1
  -- Use the lemma describing sums over `Fin 2`.
  simpa using Fin.sum_univ_two (fun i : Fin 2 => v i * w i)