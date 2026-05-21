import Mathlib

lemma Basis.toMatrix_zero_family
  {ι κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] (e : Basis ι R M) :
  e.toMatrix (fun _ : κ ↦ (0 : M)) = 0 := by
  sorry
