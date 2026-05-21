import Mathlib

/-- In an abelian category with a projective generator, `Tor_1` detects epimorphisms. -/
lemma epi_of_Tor1_zero
  {C : Type*} [Category C] [Abelian C]
  (G : C) [Projective G] (hG : IsGenerator G)
  {X Y : C} (f : X ⟶ Y)
  (hTor : ∀ Z : C, Tor₁ C Z X ⟶ Tor₁ C Z Y = 0) :
  Epi f := by
  sorry
