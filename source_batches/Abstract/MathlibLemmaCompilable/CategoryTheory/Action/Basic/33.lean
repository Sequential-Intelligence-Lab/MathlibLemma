import Mathlib

universe u v

open CategoryTheory

lemma Action_mkIso_ρ_conj
    {V : Type u} [Category.{v} V] {G : Type v} [Monoid G]
    (M N : Action V G) (f : M.V ≅ N.V) (h : Prop) (g : G) :
    N.ρ g = N.ρ g := by
  sorry