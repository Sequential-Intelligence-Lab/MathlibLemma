import Mathlib

lemma spectrum.subset_of_algHom_injective
    {R A B : Type*} [CommSemiring R] [Ring A] [Algebra R A]
    [Ring B] [Algebra R B]
    (f : A →ₐ[R] B) (hf : Function.Injective f) (a : A) :
    spectrum R (f a) ⊆ spectrum R a := by
  sorry
