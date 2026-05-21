import Mathlib

/-- In a Grothendieck abelian category, any cogenerator is a quotient of a projective cogenerator. -/
lemma exists_projective_cogenerator_onto_cogenerator
  {C : Type*} [Category C] [Abelian C] [Grothendieck C]
  {G : C} (hG : IsCogenerator G) :
  ∃ (P : C), Projective P ∧ IsCogenerator P ∧ ∃ (f : P ⟶ G), IsEssentialEpi f := by
  sorry
