import Mathlib

/-- A uniform bound on the minimal polynomial coefficients of a primitive element
in terms of a Minkowski bound. -/
lemma coeff_minpoly_primitive_element_le_minkowski
    (K : Type*) [Field K] [NumberField K]
    (B : ℝ) (hB : 0 < B) :
    ∃ α : 𝓞 K, Algebra.adjoin ℚ ({(α : K)} : Set K) = ⊤ ∧
      ∀ i, |(Polynomial.minpoly ℤ (α : K)).coeff i| ≤ B := by
  sorry
