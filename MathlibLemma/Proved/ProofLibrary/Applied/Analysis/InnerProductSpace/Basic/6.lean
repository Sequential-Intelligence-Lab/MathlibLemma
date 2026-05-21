import Mathlib

open scoped RealInnerProductSpace

lemma inner_sub_left_real {E : Type*}
    [SeminormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x y z : E) :
    ⟪x - y, z⟫ = ⟪x, z⟫ - ⟪y, z⟫ := by
  calc
    ⟪x - y, z⟫
        = ⟪x + -y, z⟫ := by simp [sub_eq_add_neg]
    _   = ⟪x, z⟫ + ⟪-y, z⟫ := by
          simpa using inner_add_left x (-y) z
    _   = ⟪x, z⟫ + -⟪y, z⟫ := by
          simp [inner_neg_left]
    _   = ⟪x, z⟫ - ⟪y, z⟫ := by
          simpa [sub_eq_add_neg]
