import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


universe u v

open CategoryTheory

lemma Action.functorCategoryEquivalence_unitIso_hom_app_V
    {V : Type u} [Category.{v} V] {G : Type v} [Monoid G]
    (M : Action V G) :
    ((Action.functorCategoryEquivalence (V := V) (G := G)).unitIso.app M).hom.hom =
      𝟙 M.V := by
  sorry