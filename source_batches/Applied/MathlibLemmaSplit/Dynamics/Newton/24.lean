import Mathlib

/-- For a polynomial over a field, the Newton map is a birational self-map of the affine line
whenever the derivative is nonzero. -/
lemma Polynomial.newtonMap_birational
    {K : Type*} [Field K] (P : K[X])
    (hderiv : Polynomial.derivative P ≠ 0) :
    ∃ (φ ψ : K[X]) (hφψ : φ.comp ψ = Polynomial.X) (hψφ : ψ.comp φ = Polynomial.X),
      ∀ x, P.newtonMap x = (aeval x φ) := by
  sorry
