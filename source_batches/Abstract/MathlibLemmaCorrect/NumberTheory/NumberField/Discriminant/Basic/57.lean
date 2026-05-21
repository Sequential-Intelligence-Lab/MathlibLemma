import Mathlib

/-- A bound on the height of the minimal polynomial of a primitive element
of a number field with bounded discriminant. -/
lemma height_minpoly_primitive_of_discr_le
    (K : Type*) [Field K] [NumberField K]
    {N : ℕ} (hN : |NumberField.discr K| ≤ N) :
    ∃ α : 𝓞 K, Algebra.adjoin ℚ ({(α : K)} : Set K) = ⊤ ∧
      Polynomial.height (Polynomial.minpoly ℤ (α : K)) ≤
        (hermiteTheorem.boundOfDiscBdd N : ℝ) := by
  sorry
