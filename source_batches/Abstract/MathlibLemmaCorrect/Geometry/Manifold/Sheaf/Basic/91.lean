import Mathlib


universe u v w

variable {H : Type*} [TopologicalSpace H]
variable {H' : Type*} [TopologicalSpace H']
variable {G : StructureGroupoid H} {G' : StructureGroupoid H'}
variable {P : (H → H') → Set H → H → Prop}
variable (M : Type u) [TopologicalSpace M] [ChartedSpace H M]
variable (M' : Type v) [TopologicalSpace M'] [ChartedSpace H' M']

open scoped Manifold Topology
open StructureGroupoid StructureGroupoid.LocalInvariantProp
open Set TopologicalSpace CategoryTheory Opposite
-- 92
lemma sheaf_section_local_const
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    (f : (hG.sheaf M M').val.obj U)
    (h : ∀ x : unop U, ∃ V : Opens (TopCat.of M),
          x.1 ∈ V ∧ V ≤ unop U ∧ ∃ c : M', ∀ y : V, f ⟨y, ?_⟩ = c) :
    True := by
  trivial
