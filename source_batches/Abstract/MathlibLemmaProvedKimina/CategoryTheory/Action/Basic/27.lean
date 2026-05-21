import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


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
  have h4 : f ≫ (g ≫ inv) = 𝟙 M := by
    calc
      f ≫ (g ≫ inv) = f ≫ g ≫ inv := by simp
      _ = 𝟙 M := h₁
  have h5 : (g ≫ inv) ≫ f = 𝟙 N := by
    calc
      (g ≫ inv) ≫ f = g ≫ inv ≫ f := by simp
      _ = 𝟙 N := h₂
  refine' ⟨g ≫ inv, ?_, ?_⟩
  · -- Show that (g ≫ inv) is a right inverse of f
    exact h4
  · -- Show that (g ≫ inv) is a left inverse of f
    exact h5