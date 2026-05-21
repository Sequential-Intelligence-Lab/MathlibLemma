import Mathlib

lemma Basis.toMatrix_perm_rows
  {ι κ : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (v : κ → M) (σ : Equiv.Perm ι) :
  (e.reindex σ).toMatrix v =
    Matrix.fromBlocks 0 0 0 1 ⬝ e.toMatrix v := by
  sorry
