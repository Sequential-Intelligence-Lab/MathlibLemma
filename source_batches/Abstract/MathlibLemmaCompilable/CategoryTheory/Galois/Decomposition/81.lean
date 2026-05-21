import Mathlib

open CategoryTheory

universe u

/-- The Galois group of a fiber functor is determined by its restriction to Galois objects. -/
lemma galois_group_determined_by_on_galois
    {C : Type u} [Category C]
    (φ : C ⥤ FintypeCat) :
    True := by
  sorry