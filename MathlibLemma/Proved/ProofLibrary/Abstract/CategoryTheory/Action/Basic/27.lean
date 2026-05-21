import Mathlib

open CategoryTheory

namespace CategoryTheory

-- Use the existing `Action` from Mathlib with the correct arguments order.
@[reducible]
def MyAction (V G : Type _) [Category V] [Monoid G] :=
  Action V (MonCat.of G)

@[reducible]
def MyAction.Hom {V G : Type _} [Category V] [Monoid G]
    (M N : MyAction V G) :=
  M ⟶ N

lemma MyAction_Hom_isIso_of_comp_left_cancel
    {V : Type*} [Category V]
    {G : Type*} [Monoid G]
    {M N K : MyAction V G}
    (f : M ⟶ N) (g : N ⟶ K)
    (hg : IsIso g)
    (h : ∀ (h₁ h₂ : K ⟶ M), g ≫ h₁ = g ≫ h₂ → h₁ = h₂)
    (inv : K ⟶ M)
    (h₁ : f ≫ g ≫ inv = 𝟙 M)
    (h₂ : g ≫ inv ≫ f = 𝟙 N) :
    IsIso f := by
  -- We can take `g ≫ inv` as the inverse of `f`.
  refine ⟨⟨g ≫ inv, ?_, ?_⟩⟩
  · -- Show `f ≫ (g ≫ inv) = 𝟙 M`
    -- This is exactly `h₁`, up to associativity.
    simpa [Category.assoc] using h₁
  · -- Show `(g ≫ inv) ≫ f = 𝟙 N`
    -- This is exactly `h₂`, up to associativity.
    simpa [Category.assoc] using h₂

end CategoryTheory
