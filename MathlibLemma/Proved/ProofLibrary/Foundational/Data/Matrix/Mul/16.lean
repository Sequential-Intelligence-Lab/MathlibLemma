import Mathlib

lemma dotProduct_pair [NonUnitalNonAssocSemiring α]
    (v w : Fin 2 → α) :
    v ⬝ᵥ w = v ⟨0, by decide⟩ * w ⟨0, by decide⟩
      + v ⟨1, by decide⟩ * w ⟨1, by decide⟩ := by
  classical
  -- Unfold the dot product and rewrite the finite sum over `Fin 2`
  simpa [dotProduct, Fin.sum_univ_two]
