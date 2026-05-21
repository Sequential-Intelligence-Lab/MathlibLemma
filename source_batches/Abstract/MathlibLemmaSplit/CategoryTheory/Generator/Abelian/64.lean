import Mathlib

/-- In an abelian category, any injective object is a direct summand of a product of copies
of an injective coseparator. -/
lemma injective_is_summand_of_coseparator_pi
  {C : Type*} [Category C] [Abelian C] [HasProducts C]
  (G : C) [Injective G] (hG : IsCoseparator G)
  (X : C) [Injective X] :
  ∃ (ι : Type*) (f : X ⟶ ∏ (fun _ : ι => G)) (g : ∏ (fun _ : ι => G) ⟶ X),
    f ≫ g = 𝟙 X := by
  sorry
