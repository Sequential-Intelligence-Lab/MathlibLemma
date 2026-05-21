import Mathlib

lemma Basis.toMatrix_map_subtype
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (s : Set ι) :
  (e.restrict s).toMatrix (fun i ↦ e i) =
    Matrix.submatrix (e.toMatrix e) (fun i ↦ (⟨i, ?_⟩ : s)) fun j ↦ j := by
  sorry
