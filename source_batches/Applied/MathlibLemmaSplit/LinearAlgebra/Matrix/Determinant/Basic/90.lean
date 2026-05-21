import Mathlib


/-
The following are purely hypothetical / proposed lemmas.
They are intentionally left with `sorry` proofs.
-/
-- 91. Determinant of random matrix is almost surely nonzero over ℝ with continuous distribution
lemma MeasureTheory.ae_det_ne_zero_of_continuous
    {n : Type*} [Fintype n] [DecidableEq n]
    (μ : Measure (Matrix n n ℝ))
    (hμ : ∀ i j, (fun A => A i j) ⁻¹' {0} ∈ μ.nullMeasurableSet) :
    ∀ᵐ A ∂μ, A.det ≠ 0 := by
  sorry
