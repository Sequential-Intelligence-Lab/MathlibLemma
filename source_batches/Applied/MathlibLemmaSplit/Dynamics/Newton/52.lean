import Mathlib

/-- If `P` has degree one, then the Newton map is constant and sends every point to the unique
root in any field extension. -/
lemma Polynomial.newtonMap_degree_one_constant
    {K : Type*} [Field K] {P : K[X]} (hdeg : P.natDegree = 1) :
    ∃ r : K, ∀ L : Type* [Field L] [Algebra K L] (x : L),
      P.newtonMap x = algebraMap K L r := by
  sorry
