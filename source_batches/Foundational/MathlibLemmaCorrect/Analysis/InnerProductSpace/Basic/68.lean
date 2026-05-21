import Mathlib

lemma inner_imaginary_part_eq_real_inner_I_smul {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℂ E]
    (x y : E) :
    (Complex.im ⟪x, y⟫_ℂ) =
      -⟪x, (Complex.I : ℂ) • y⟫_ℝ := by
  sorry
