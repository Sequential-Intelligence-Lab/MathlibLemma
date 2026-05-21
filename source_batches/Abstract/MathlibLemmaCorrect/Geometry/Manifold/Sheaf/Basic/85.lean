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
-- 86
lemma sheaf_section_comp_equiv_apply
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ} (e : unop U ≃ unop U)
    (f : (hG.sheaf M M').val.obj U) (x : unop U) :
    ((⟨fun x => f (e.symm x), ?_⟩ :
      (hG.sheaf M M').val.obj U) x) = f (e.symm x) := by
  sorry
