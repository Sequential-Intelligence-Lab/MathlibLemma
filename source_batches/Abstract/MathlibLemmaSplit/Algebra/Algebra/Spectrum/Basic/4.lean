import Mathlib

lemma spectrum.monotone_of_alg_hom_injective
    {R A B : Type*} [CommSemiring R] [Ring A] [Algebra R A] [Ring B] [Algebra R B]
    (f : A →ₐ[R] B) (hf : Function.Injective f)
    (a b : A) (h : a ≤ b) :
    spectrum R (f a) ⊆ spectrum R (f b) := by
  sorry
