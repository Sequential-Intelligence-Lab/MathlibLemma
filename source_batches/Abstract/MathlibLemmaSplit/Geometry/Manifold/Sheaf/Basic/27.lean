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
-- 28
lemma sheaf_section_ext_on_open
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    {V : Opens (TopCat.of M)} (hV : V ≤ unop U)
    {f g : (hG.sheaf M M').val.obj U}
    (h : ∀ x : V, (f : (unop U) → M') ⟨x, hV x.property⟩ =
                   (g : (unop U) → M') ⟨x, hV x.property⟩) :
    f = g := by
  sorry
