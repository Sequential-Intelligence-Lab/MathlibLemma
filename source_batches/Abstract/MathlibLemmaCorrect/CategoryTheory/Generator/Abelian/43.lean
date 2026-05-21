import Mathlib

/-- The forgetful functor from the category of injective objects is faithful. -/
lemma injective_forget_faithful
  {C : Type*} [Category C] [Abelian C] :
  Faithful (Injective.forget C) := by
  sorry
