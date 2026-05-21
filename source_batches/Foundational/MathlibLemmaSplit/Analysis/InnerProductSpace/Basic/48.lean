import Mathlib

lemma inner_real_im_eq_zero_of_self {E : Type*} [InnerProductSpace ℂ E]
    [SeminormedAddCommGroup E] (x : E) :
    (Complex.im ⟪x, x⟫_ℂ) = 0 := by
  sorry
