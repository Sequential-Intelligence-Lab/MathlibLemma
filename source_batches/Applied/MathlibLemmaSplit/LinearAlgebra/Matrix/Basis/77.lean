import Mathlib

lemma Basis.toMatrix_perm_columns
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype κ]
  (e : Basis ι R M) (v : κ → M) (σ : Equiv.Perm κ) :
  e.toMatrix (fun j ↦ v (σ j)) =
    (e.toMatrix v) ⬝ Matrix.fromBlocks 0 0 0 1 := by
  sorry
