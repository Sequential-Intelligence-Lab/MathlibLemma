import Mathlib

-- 79. A lemma: polynomial density in `C([0,1],E)` for finite-dimensional `E`
lemma polynomials_dense_vector_valued
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] :
    DenseRange
      (fun p : Polynomial ℝ ⊗[ℝ] E =>
        (fun x : I =>
          (TensorProduct.map (LinearIsometry.id _) (1 : E →L[ℝ] E)) p)) := by
  sorry
