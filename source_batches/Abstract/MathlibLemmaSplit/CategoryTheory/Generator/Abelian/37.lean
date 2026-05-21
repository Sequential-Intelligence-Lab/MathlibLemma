import Mathlib

/-- A functor preserving injectives and having a right adjoint reflects enough injectives. -/
lemma EnoughInjectives.of_reflects
  {C D : Type*} [Category C] [Category D] [Abelian C] [Abelian D]
  (F : C ⥤ D) (G : D ⥤ C) (hAdj : F ⊣ G)
  (hF : ∀ X, Injective (F.obj X) → Injective X)
  [EnoughInjectives D] :
  EnoughInjectives C := by
  sorry
