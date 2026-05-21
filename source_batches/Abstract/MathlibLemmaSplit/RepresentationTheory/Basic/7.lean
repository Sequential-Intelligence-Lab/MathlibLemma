import Mathlib


/-
The lemmas below are intentionally left with `by sorry`.
They are meant as potential additions to mathlib and are not proved here.
-/
-- 8. MonoidHom ext for representations
lemma Representation.comp_monoidHom_apply
    {k G G' V : Type*} [CommSemiring k] [Monoid G] [Monoid G']
    [AddCommMonoid V] [Module k V]
    (ρ : Representation k G V) (φ : G' →* G) (g : G') :
    (Representation.comp_monoidHom ρ φ) g = ρ (φ g) := by
  sorry
