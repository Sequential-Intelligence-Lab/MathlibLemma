import Mathlib

/-- In an abelian category, if `G` is a projective cogenerator then every object is a quotient
of a coproduct of copies of `G`. -/
lemma exists_epi_from_sigma_of_projective_cogenerator
  {C : Type*} [Category C] [Abelian C] [HasCoproducts C]
  (G : C) [Projective G] (hG : IsCogenerator G) (X : C) :
  ∃ (ι : Type*) (f : ∐ (fun _ : ι => G) ⟶ X), Epi f := by
  sorry
