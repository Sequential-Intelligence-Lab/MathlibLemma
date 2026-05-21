import Mathlib

lemma Basis.toMatrix_map_add
  {ι : Type*} {R S M : Type*} [CommSemiring R] [Semiring S]
  [Algebra R S] (b : Basis ι R S) (v w : ι → S) :
  b.toMatrix (fun i ↦ v i + w i) =
    b.toMatrix v + b.toMatrix w := by
  sorry
