import Mathlib

/-- In a Grothendieck abelian category, there exists an injective cogenerator. -/
lemma exists_injective_cogenerator_of_grothendieck
  {C : Type*} [Category C] [Abelian C]
  [HasColimits C] [AB5 C] [Grothendieck C] :
  ∃ (G : C), Injective G ∧ IsCogenerator G := by
  sorry
