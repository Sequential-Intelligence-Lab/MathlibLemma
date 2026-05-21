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
-- 81
lemma sheaf_section_eq_of_eqOn_open
    (hG : LocalInvariantProp G G' P)
    {U : (Opens (TopCat.of M))ᵒᵖ}
    {V : Set (unop U)} (hV : IsOpen V) (hnonempty : V.Nonempty)
    (f g : (hG.sheaf M M').val.obj U)
    (h : ∀ x ∈ V, f x = g x) :
    f = g := by
  sorry
