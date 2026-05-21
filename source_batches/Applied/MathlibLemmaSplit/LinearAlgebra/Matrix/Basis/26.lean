import Mathlib

lemma Basis.toMatrix_eq_basis_toMatrix_equiv
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (b : Basis κ R M) (e' : κ ≃ ι) :
  e.toMatrix (fun i ↦ b (e'.symm i)) =
    Basis.toMatrix e b := by
  sorry
