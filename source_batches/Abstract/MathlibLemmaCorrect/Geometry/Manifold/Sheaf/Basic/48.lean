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
-- 49
lemma sheaf_section_induction
    (hG : LocalInvariantProp G G' P)
    (U : (Opens (TopCat.of M))ᵒᵖ)
    {C : (hG.sheaf M M').val.obj U → Prop}
    (h0 : ∀ f, C f)
    (hres : ∀ {V : (Opens (TopCat.of M))ᵒᵖ} (i : V ⟶ U) (f : (hG.sheaf M M').val.obj U),
      C f → C ((hG.sheaf M M').val.map i f)) :
    ∀ f, C f := by
  sorry
