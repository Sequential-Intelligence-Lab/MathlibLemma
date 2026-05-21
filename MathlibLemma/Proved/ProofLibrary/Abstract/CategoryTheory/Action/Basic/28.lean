import Mathlib

universe u v

open CategoryTheory

lemma Action_Hom_comp_eq_iff
    {V : Type u} [Category.{v} V] {G : Type v} [Monoid G]
    {M N K : Action V G} {f₁ f₂ : M ⟶ N} (g : N ⟶ K)
    [IsIso g] :
    f₁ ≫ g = f₂ ≫ g ↔ f₁ = f₂ := by
  constructor
  · intro h
    -- Compose both sides with the inverse of `g` on the right
    have := congrArg (fun k : M ⟶ K => k ≫ inv g) h
    -- Simplify using associativity and isomorphism identities
    simpa [Category.assoc] using this
  · intro h
    -- If f₁ = f₂, then f₁ ≫ g = f₂ ≫ g by congruence
    simpa [h]
