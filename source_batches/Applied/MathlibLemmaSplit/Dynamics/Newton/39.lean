import Mathlib

/-- If `P` and `Q` are coprime, then the Newton map for `P * Q` can be decomposed relative
to the Chinese remainder decomposition of the roots. -/
lemma Polynomial.newtonMap_mul_of_isCoprime
    {K : Type*} [Field K]
    (P Q : K[X]) (hcop : IsCoprime P Q) :
    ∃ (φP φQ : K[X]), ∀ x,
      (P * Q).newtonMap x =
        (aeval x φP) + (aeval x φQ) := by
  sorry
