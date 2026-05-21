import Mathlib

/-- Under completeness and a smallness condition on the derivative, Newton iteration converges
to a root in a nonarchimedean normed ring. -/
lemma Polynomial.tendsto_iterate_newtonMap
    {R : Type*} [NontriviallyNormedField R] [CompleteSpace R]
    (P : R[X]) {x₀ r : R}
    (hr : aeval r P = 0)
    (hderiv : IsUnit (aeval r (Polynomial.derivative P)))
    (hsmall : ‖aeval x₀ P‖ ≤ ‖aeval x₀ (Polynomial.derivative P)‖^2) :
    Filter.Tendsto (fun n ↦ P.newtonMap^[n] x₀) Filter.atTop (Filter.pure r) := by
  sorry
