import Mathlib

lemma spectrum.image_algHom_eq_image
    {F R A B : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    [Ring B] [Algebra R B] [FunLike F A B] [AlgHomClass F R A B]
    (f : F) (a : A) :
    (fun r => r) ⁻¹' spectrum R ((f : A → B) a) ⊆ spectrum R a := by
  sorry
