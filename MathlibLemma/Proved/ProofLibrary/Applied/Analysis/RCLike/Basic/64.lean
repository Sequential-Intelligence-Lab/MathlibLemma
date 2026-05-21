import Mathlib

lemma RCLike.conj_inv' (K : Type*) [RCLike K] (z : K) :
    (star z)⁻¹ = star (z⁻¹) := by
  simpa using (star_inv z).symm
