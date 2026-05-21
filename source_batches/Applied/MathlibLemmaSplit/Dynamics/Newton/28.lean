import Mathlib

/-- A generalized Hensel-type lemma from the Newton iteration formulation:
if the Newton iteration is eventually constant in a complete separated algebra,
then its limit is a root. -/
lemma Polynomial.root_of_tendsto_iterate_newtonMap
    {R : Type*} [CommRing R]
    {S : Type*} [Semiring S] [TopologicalSpace S] [T1Space S]
    [Algebra R S] [CompleteSpace S] [SeparatedSpace S]
    (P : R[X]) {x : S}
    (hx : Filter.Tendsto (fun n ↦ P.newtonMap^[n] x) Filter.atTop (Filter.pure x)) :
    aeval x P = 0 ∨ ¬ IsUnit (aeval x (Polynomial.derivative P)) := by
  sorry
