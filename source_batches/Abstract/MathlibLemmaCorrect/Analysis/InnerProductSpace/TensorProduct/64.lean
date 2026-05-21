import Mathlib

lemma TensorProduct.re_inner_self_eq_inner_real
    {E F : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [NormedAddCommGroup F] [InnerProductSpace ℂ F]
    (x : E ⊗[ℂ] F) :
    RealInner.inner (E := E ⊗[ℂ] F) x x =
      IsROrC.re (inner ℂ x x) := by
  sorry
