import Mathlib

lemma Basis.toMatrix_map_id
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] (b : Basis ι R M) (v : ι → M) :
  (b.map (LinearEquiv.refl R M)).toMatrix v = b.toMatrix v := by
  sorry
