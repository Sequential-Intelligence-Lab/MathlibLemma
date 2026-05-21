import Mathlib

-- 55. Approximation of continuous map on `[0,1]` with vector-valued polynomials
lemma vector_polynomials_dense
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] :
    DenseRange (fun p : Polynomial ℝ →L[ℝ] E =>
      (fun x : I => p (Polynomial.X) ((x : ℝ)))) := by
  sorry
