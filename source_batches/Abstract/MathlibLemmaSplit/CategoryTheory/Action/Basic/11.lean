import Mathlib

lemma Action.ρ_comp_conj {V : Type*} [Category V]
    {G : Type*} [Group G] (A : Action V G) (g h : G) :
    A.ρ (g * h * g⁻¹) = A.ρ g ≫ A.ρ h ≫ A.ρ g⁻¹ := by
  sorry
