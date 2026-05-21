import Mathlib

lemma Basis.toMatrix_block_diagonal_family
  {ι κ : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] [DecidableEq κ]
  (e : Basis ι R M) (v : κ → ι → M) :
  e.toMatrix (fun ij ↦ v ij.snd ij.fst) =
    Matrix.of fun i j ↦ e.repr (v j.snd j.fst) i := by
  sorry
