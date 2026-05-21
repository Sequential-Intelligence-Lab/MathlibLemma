import Mathlib

lemma Basis.toMatrix_comp_repr
  {ι κ : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (b : Basis κ R M) :
  e.toMatrix (fun i ↦ b i) =
    LinearMap.toMatrix b e (LinearEquiv.toLinearMap (b.equiv e)) := by
  sorry
