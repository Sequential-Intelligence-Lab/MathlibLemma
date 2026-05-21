import Mathlib

lemma Basis.toMatrix_constr_comp
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) (g : κ → κ) :
  e.toMatrix (fun j ↦ v (g j)) =
    LinearMap.toMatrix e e (e.constr _ (fun j ↦ v (g j))) := by
  sorry
