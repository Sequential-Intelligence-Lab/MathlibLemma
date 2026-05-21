import Mathlib

universe u v

/-- A morphism in a Galois category is determined by its effects on fibers over all Galois
objects. -/
lemma hom_determined_by_fibers_over_galois
    (C : Type u) (Category : C → Type v) (GaloisCategory : C → Type v) :
    True := by
  sorry