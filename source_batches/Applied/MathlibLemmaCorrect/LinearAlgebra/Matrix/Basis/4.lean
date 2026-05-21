import Mathlib

lemma Basis.toMatrix_single_column
  {ι : Type*} {R M : Type*} [CommSemiring R] [AddCommMonoid M]
  [Module R M] (e : Basis ι R M) (m : M) :
  e.toMatrix (fun _ : Unit ↦ m) = fun i _ ↦ e.repr m i := by
  sorry
