import Mathlib

lemma dotProduct_pair [NonUnitalNonAssocSemiring α]
    (v w : Fin 2 → α) :
    v ⬝ᵥ w = v ⟨0, by decide⟩ * w ⟨0, by decide⟩
      + v ⟨1, by decide⟩ * w ⟨1, by decide⟩ := by
  classical
  -- `dotProduct` on `Fin 2 → α` is the sum over `Fin 2` of pointwise products.
  -- `Fin.sum_univ_two` rewrites that sum as the sum of the two coordinates.
  simpa [dotProduct, Fin.sum_univ_two]