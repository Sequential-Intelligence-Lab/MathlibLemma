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
-- 27
lemma sheaf_map_surjective_of_openEmbedding
    (hG : LocalInvariantProp G G' P)
    {U V : (Opens (TopCat.of M))ᵒᵖ} (i : U ⟶ V)
    (hi : OpenEmbedding (Opens.inclusion (CategoryTheory.leOfHom i.unop))) :
    Function.Surjective fun f : (hG.sheaf M M').val.obj U =>
      (hG.sheaf M M').val.map i f := by
  sorry
