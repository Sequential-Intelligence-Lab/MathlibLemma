import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open CategoryTheory

universe v u

namespace CategoryTheory

variable {C : Type v} [Category C]
variable {D : Type u} [Category D]

/-- Pointwise characterization of equality of natural transformations. -/
lemma NatTrans.eq_iff_app_eq
    {F G : C ⥤ D} {η θ : F ⟶ G} :
    η = θ ↔ ∀ X : C, η.app X = θ.app X := by
  constructor
  · -- Assume η = θ, prove ∀ X : C, η.app X = θ.app X
    intro h
    intro X
    rw [h]
  · -- Assume ∀ X : C, η.app X = θ.app X, prove η = θ
    intro h
    have h1 : η.app = θ.app := by
      funext X
      exact h X
    apply NatTrans.ext
    exact h1
end CategoryTheory