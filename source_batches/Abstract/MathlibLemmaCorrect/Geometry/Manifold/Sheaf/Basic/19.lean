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
-- 20
lemma sheaf_section_unique_glue
    (hG : LocalInvariantProp G G' P)
    {U : Opens (TopCat.of M)} {ι : Type*} (V : ι → Opens (TopCat.of M))
    (hcov : U.1 ⊆ ⋃ i, (V i).1)
    (f : ∀ i, (hG.sheaf M M').val.obj (op (V i)))
    (hcomp : ∀ i j,
      ((hG.sheaf M M').val.map
        (homOfLE (by intro x hx; exact And.left hx)).op (f i) :
        _) =
      (hG.sheaf M M').val.map
        (homOfLE (by intro x hx; exact And.right hx)).op (f j)) :
    ∃! g : (hG.sheaf M M').val.obj (op U),
      ∀ i,
        (hG.sheaf M M').val.map (homOfLE ?_).op g = f i := by
  sorry
