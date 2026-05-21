import Mathlib

/-- Characterization of points where the Newton map is locally constant in terms of higher order
derivatives. -/
lemma Polynomial.newtonMap_locally_constant_of_high_derivatives_zero
    {K : Type*} [Field K] (P : K[X]) {x : K}
    (h1 : aeval x P = 0)
    (h2 : aeval x (Polynomial.derivative P) = 0)
    (hn : ∀ n ≥ 2, aeval x (Polynomial.derivative^[n] P) = 0) :
    ∃ s : Set K, x ∈ s ∧ IsOpen s ∧ ∀ y ∈ s, P.newtonMap y = x := by
  sorry
