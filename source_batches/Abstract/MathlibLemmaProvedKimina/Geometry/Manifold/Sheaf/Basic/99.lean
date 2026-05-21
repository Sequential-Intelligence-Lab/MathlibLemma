import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


universe u v w

variable {H : Type*} [TopologicalSpace H]
variable {H' : Type*} [TopologicalSpace H']
variable {G : StructureGroupoid H} {G' : StructureGroupoid H'}
variable {P : (H → H') → Set H → H → Prop}
variable (M : Type u) [TopologicalSpace M] [ChartedSpace H M]
variable (M' : Type u) [TopologicalSpace M'] [ChartedSpace H' M']

open scoped Manifold Topology
open StructureGroupoid StructureGroupoid.LocalInvariantProp
open Set TopologicalSpace CategoryTheory Opposite

theorem sheaf_section_eq_iff
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    (f g : (hG.sheaf (M := M) (M' := M')).1.obj U) :
    f = g ↔ ∀ x, f x = g x := by
  constructor
  · -- Assume f = g, prove ∀ x, f x = g x
    intro h
    intro x
    rw [h]
  · -- Assume ∀ x, f x = g x, prove f = g
    intro h
    apply Subtype.val_injective
    apply funext
    intro x
    have h1 := h x
    simpa using h1