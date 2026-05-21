import Mathlib

/-- If `G` is a cogenerator and `C` has enough projectives, there is a projective cogenerator
mapping epimorphically to `G`. -/
lemma exists_epi_from_projective_cogenerator
  {C : Type*} [Category C] [Abelian C] [HasColimits C] [EnoughProjectives C]
  {G : C} (hG : IsCogenerator G) :
  ∃ (P : C), Projective P ∧ IsCogenerator P ∧ ∃ f : P ⟶ G, Epi f := by
  sorry
