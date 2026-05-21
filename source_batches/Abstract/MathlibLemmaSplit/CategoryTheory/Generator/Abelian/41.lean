import Mathlib

/-- In a Grothendieck abelian category, there exists an injective coseparator. -/
lemma exists_injective_coseparator_of_grothendieck
  {C : Type*} [Category C] [Abelian C]
  [HasLimits C] [HasColimits C] [AB5 C] [Grothendieck C] :
  ∃ (G : C), Injective G ∧ IsCoseparator G := by
  sorry
