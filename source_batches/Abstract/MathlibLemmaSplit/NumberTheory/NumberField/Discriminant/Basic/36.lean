import Mathlib

/-- A relation between the discriminant and the trace bilinear form on `𝓞 K`. -/
lemma det_trace_eq_discr
    (K : Type*) [Field K] [NumberField K]
    (b : Basis (Fin (FiniteDimensional.finrank ℚ K)) ℤ (𝓞 K)) :
    (Matrix.det (Matrix.of fun i j =>
      Algebra.trace ℚ K ((b i : K) * (b j : K)))) =
      NumberField.discr K := by
  sorry
