import Mathlib

/-- If the Newton map is injective on an open subset of a field, then the polynomial has simple
roots on that subset. -/
lemma Polynomial.simple_roots_of_newtonMap_injective_on_open
    {K : Type*} [Field K]
    (P : K[X]) (U : Set K) (hU : IsOpen U)
    (hinj : Set.InjOn P.newtonMap U) :
    ∀ x ∈ U, aeval x P = 0 → aeval x (Polynomial.derivative P) ≠ 0 := by
  sorry
