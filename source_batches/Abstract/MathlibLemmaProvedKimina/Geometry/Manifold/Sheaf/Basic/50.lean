import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


universe u v w

variable {H : Type u} [TopologicalSpace H]
variable {H' : Type v} [TopologicalSpace H']
variable {G : StructureGroupoid H} {G' : StructureGroupoid H'}
variable {P : (H → H') → Set H → H → Prop}
variable (M : Type w) [TopologicalSpace M] [ChartedSpace H M]
variable (M' : Type w) [TopologicalSpace M'] [ChartedSpace H' M']

open scoped Manifold Topology
open StructureGroupoid StructureGroupoid.LocalInvariantProp
open Set TopologicalSpace CategoryTheory Opposite

lemma localPredicate_image
    (hG : LocalInvariantProp G G' P)
    {U : Opens M} (f : U → M') :
    ((hG.localPredicate (M := M) (M' := M')).pred f) →
      ∀ x : U, ∃ V : Opens M, x.1 ∈ V ∧ True := by
  intro h
  intro x
  refine ⟨U, ?_, ?_⟩
  · -- Show that x.1 ∈ U
    simpa using x.2
  · -- Show that True
    simp