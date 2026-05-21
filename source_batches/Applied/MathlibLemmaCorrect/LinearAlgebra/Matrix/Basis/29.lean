import Mathlib

lemma Basis.toMatrix_span_eq
  {ι : Type*} {R M : Type*} [CommSemiring R]
  [AddCommMonoid M] [Module R M]
  (e : Basis ι R M) (v : ι → M) :
  (Submodule.span R (Set.range v)) =
    ⊥ ↔ e.toMatrix v = 0 := by
  sorry
