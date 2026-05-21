import Mathlib

/-- If a number field `K` has discriminant a square, then its ring of integers is a free
`ℤ`-module with an orthogonal basis for the trace form. -/
lemma exists_trace_orthogonal_basis_of_discr_square
    (K : Type*) [Field K] [NumberField K]
    (h : ∃ m : ℤ, NumberField.discr K = m ^ 2) :
    ∃ b : Basis (Fin n) ℤ (𝓞 K), True := by
  -- Placeholder statement; `n` will be `finrank ℚ K` in a real lemma.
  sorry
