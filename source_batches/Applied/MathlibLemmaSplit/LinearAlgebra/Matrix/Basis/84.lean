import Mathlib

lemma Basis.toMatrixEquiv_map_submodule
  {ι : Type*} {R M : Type*} [CommRing R]
  [AddCommGroup M] [Module R M] [Fintype ι]
  (e : Basis ι R M) (P : Submodule R M) (h : (↑P : Set M).Finite) :
  ∃ (bP : Basis {x : M // x ∈ P} R P),
    True := by
  sorry
