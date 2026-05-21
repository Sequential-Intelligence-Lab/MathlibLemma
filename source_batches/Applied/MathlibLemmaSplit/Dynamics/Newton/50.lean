import Mathlib

/-- The Newton map for a polynomial preserves separable closure of a field. -/
lemma Polynomial.newtonMap_mem_separableClosure
    {K : Type*} [Field K]
    (P : K[X]) {x : SeparableClosure K} :
    P.newtonMap x ∈ (⊥ : Subfield (SeparableClosure K)).closure := by
  sorry
