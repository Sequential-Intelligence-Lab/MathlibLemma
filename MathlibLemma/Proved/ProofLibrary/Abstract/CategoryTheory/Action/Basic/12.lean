import Mathlib

open CategoryTheory

namespace CategoryTheory

namespace Action

lemma ρ_subsingleton {V : Type*} [Category V]
    {G : Type*} [Monoid G] [Subsingleton G] (A : Action V G) :
    ∀ g, A.ρ g = 𝟙 A.V := by
  intro g
  have hg : g = (1 : G) := Subsingleton.elim _ _
  simpa [hg] using A.ρ_one

end Action

end CategoryTheory
