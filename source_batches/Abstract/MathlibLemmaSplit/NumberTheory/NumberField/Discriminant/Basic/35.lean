import Mathlib

/-- If the discriminant of a number field is squarefree, then the trace pairing is perfect
on the ring of integers. -/
lemma nondegenerate_trace_of_discr_squarefree
    (K : Type*) [Field K] [NumberField K]
    (h : Squarefree (NumberField.discr K)) :
    Nondegenerate fun x y : 𝓞 K => Algebra.trace ℚ K (x * y) := by
  sorry
