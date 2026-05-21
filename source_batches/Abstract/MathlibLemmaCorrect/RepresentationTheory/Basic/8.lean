import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 9. Restricting a representation along an injective monoid hom is faithful
lemma Representation.comp_injective_faithful
    {k G G' V : Type*} [CommSemiring k] [Monoid G] [Monoid G']
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V)
    (φ : G' →* G) (hφ : Function.Injective φ)
    (hρ : Function.Injective fun g : G => ρ g) :
    Function.Injective fun g : G' => (Representation.comp_monoidHom ρ φ) g := by
  sorry
