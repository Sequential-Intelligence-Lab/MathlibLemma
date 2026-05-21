import Mathlib

lemma Basis.toMatrix_constr_eq
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) :
  e.toMatrix v =
    LinearMap.toMatrix e e (e.constr _ v) := by
  sorry
