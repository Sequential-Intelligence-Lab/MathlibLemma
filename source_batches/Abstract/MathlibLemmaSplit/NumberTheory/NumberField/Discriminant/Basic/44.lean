import Mathlib

/-- A version of Hermite-Minkowski: for a fixed `N`, there are only finitely many isomorphism
classes of number fields with discriminant bounded by `N`. -/
lemma finite_isomorphism_classes_of_discr_bdd (N : ℕ) :
    {K : Type* // Field K ∧ NumberField K ∧ |NumberField.discr K| ≤ N}.Finite := by
  sorry
