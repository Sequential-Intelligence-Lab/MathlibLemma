import Mathlib

/-- A functor preserving projectives and having a left adjoint reflects enough projectives. -/
lemma EnoughProjectives.of_reflects
  {C D : Type*} [Category C] [Category D] [Abelian C] [Abelian D]
  (F : C ⥤ D) (G : D ⥤ C) (hAdj : G ⊣ F)
  (hF : ∀ X, Projective (F.obj X) → Projective X)
  [EnoughProjectives D] :
  EnoughProjectives C := by
  sorry
