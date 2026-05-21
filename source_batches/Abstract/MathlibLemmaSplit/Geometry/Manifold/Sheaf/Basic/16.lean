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
-- 17
lemma localPredicate_glue_of_compatible
    (hG : LocalInvariantProp G G' P)
    {ι : Type*} {U : ι → Opens (TopCat.of M)}
    (f : ∀ i, (U i → M'))
    (hf : ∀ i, ChartedSpace.LiftProp P (f i))
    (hcomp : ∀ i j x (hx : x ∈ U i ∩ U j),
      f i ⟨x, hx.1⟩ = f j ⟨x, hx.2⟩) :
    ∃ g : (⋃ i, U i : Set (TopCat.of M)) → M',
      ChartedSpace.LiftProp P g := by
  sorry
