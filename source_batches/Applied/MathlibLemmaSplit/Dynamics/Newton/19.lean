import Mathlib

/-- If `P` and `Q` have the same Newton map on a Zariski-dense subset of an integral domain
then they have the same derivative. -/
lemma Polynomial.derivative_eq_of_newtonMap_eq_on_dense
    {R : Type*} [IntegralDomain R]
    (P Q : R[X])
    (S : Set R) (hS : IsClosed (algebraicClosure R) S) (h_dense : Closure S = ⊤)
    (hPQ : ∀ x ∈ S, P.newtonMap (algebraMap R (FractionRing R) x) =
        Q.newtonMap (algebraMap R (FractionRing R) x)) :
    Polynomial.derivative P = Polynomial.derivative Q := by
  sorry
