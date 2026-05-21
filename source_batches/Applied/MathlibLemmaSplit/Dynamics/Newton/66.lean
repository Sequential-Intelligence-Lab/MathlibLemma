import Mathlib

/-- Newton map preserves rationality over a base field. -/
lemma Polynomial.newtonMap_mem_ratClosure
    {K : Type*} [Field K]
    (P : K[X]) {x : AlgebraicClosure K}
    (hx : x ∈ (IntermediateField.ratClosure (⊥ : IntermediateField K (AlgebraicClosure K))) ) :
    P.newtonMap x ∈
      (IntermediateField.ratClosure (⊥ : IntermediateField K (AlgebraicClosure K))) := by
  sorry
