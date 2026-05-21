import Mathlib

lemma Basis.toMatrix_constr_injective
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) :
  Function.Injective fun v : κ → M ↦ e.constr _ v := by
  sorry
