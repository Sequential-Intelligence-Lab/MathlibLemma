import Mathlib

/-- If all coefficients of `P` lie in a subfield `L` of `K`, then the Newton map on elements of `L`
coincides with the Newton map computed in `K`. -/
lemma Polynomial.newtonMap_restrict_scalars_subfield
    {K L : Type*} [Field K] [Field L] [Algebra L K]
    (P : L[X]) {x : L} :
    (P.map (algebraMap L K)).newtonMap (algebraMap L K x) =
      algebraMap L K (P.newtonMap x) := by
  sorry
