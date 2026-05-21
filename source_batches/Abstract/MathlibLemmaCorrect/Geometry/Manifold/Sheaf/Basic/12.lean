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
-- 13
lemma sheaf_forget_toType_injective_on_sections
    (hG : LocalInvariantProp G G' P) (U : (Opens (TopCat.of M))ᵒᵖ) :
    Function.Injective fun f : (hG.sheaf M M').val.obj U =>
      (f : (unop U) → M') := by
  sorry
