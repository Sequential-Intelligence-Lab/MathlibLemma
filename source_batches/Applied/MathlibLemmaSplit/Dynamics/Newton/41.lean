import Mathlib

/-- If `P(0) = 0` and `P'(0)` is a unit, then zero is an attracting fixed point for the Newton
map in a suitable nonarchimedean normed ring. -/
lemma Polynomial.newtonMap_contraction_near_zero
    {K : Type*} [NontriviallyNormedField K]
    (P : K[X])
    (h0 : aeval (0 : K) P = 0)
    (h0' : IsUnit (aeval (0 : K) (Polynomial.derivative P))) :
    ∃ (r : ℝ), 0 < r ∧
      ∀ {x : K}, ‖x‖ < r → ‖P.newtonMap x‖ ≤ (1/2) * ‖x‖ := by
  sorry
