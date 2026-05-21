import Mathlib


/-
Brainstormed lemmas related to multiplicative characters, their interaction with units,
ring homs, quadratic characters, sums, orders, etc. All are intentionally left as `sorry`.
-/

variable {R S R' R'' M α β γ ι : Type*}

open scoped BigOperators
/-- If the composition of a character with a ring hom is trivial, the original character
    takes values in the kernel of that hom plus zero. -/
lemma MulChar.ringHomComp_trivial_image
    {R : Type*} [CommMonoid R]
    {R' : Type*} [CommRing R']
    {R'' : Type*} [CommRing R'']
    (χ : MulChar R R') (f : R' →+* R'')
    (h : χ.ringHomComp f = 1) :
    ∀ a : R, χ a = 0 ∨ χ a ∈ Ideal.comap f ⊥ := by
  sorry
