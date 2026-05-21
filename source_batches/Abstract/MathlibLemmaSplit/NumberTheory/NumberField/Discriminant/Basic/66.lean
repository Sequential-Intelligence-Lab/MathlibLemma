import Mathlib

/-- For a given bound `N`, only finitely many rings of integers of number fields (up to
isomorphism as `ℤ`-algebras) have discriminant bounded by `N`. -/
lemma finite_integerRings_of_discr_le (N : ℕ) :
    {R : Type* // IsDomain R ∧ IsDedekindDomain R ∧
      ∃ (K : Type*) [Field K] [NumberField K],
        (by exact (IsFractionRing K R)) ∧
        |NumberField.discr K| ≤ N}.Finite := by
  sorry
