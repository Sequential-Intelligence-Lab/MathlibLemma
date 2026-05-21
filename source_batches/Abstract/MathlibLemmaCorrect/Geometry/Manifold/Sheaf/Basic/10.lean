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
-- 11
lemma sheaf_section_comp_inclusion
    (hG : LocalInvariantProp G G' P)
    {U V : Opens (TopCat.of M)} (i : U ⟶ V)
    (f : (hG.sheaf M M').val.obj (op V)) :
    ((hG.sheaf M M').val.map i.op f : _) =
      ⟨(f : V → M') ∘ Opens.inclusion (CategoryTheory.leOfHom i),
        by
          have := (StructureGroupoid.LocalInvariantProp.section_spec (M:=M) (M':=M') hG
            (op V) f)
          sorry⟩ := by
  sorry
