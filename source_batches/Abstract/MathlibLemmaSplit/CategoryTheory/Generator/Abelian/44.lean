import Mathlib

/-- The forgetful functor from the category of projective objects is faithful. -/
lemma projective_forget_faithful
  {C : Type*} [Category C] [Abelian C] :
  Faithful (Projective.forget C) := by
  sorry
