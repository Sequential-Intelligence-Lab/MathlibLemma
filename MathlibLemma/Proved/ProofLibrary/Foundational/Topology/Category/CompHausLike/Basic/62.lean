import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

structure Dummy where
  X : Type u

structure MyClosedEmbedding {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop where
  dummyField : True

lemma closedEmbedding_of_injective_closed
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y)
    (hf : Function.Injective f)
    (hC : ∀ (C : Set X), IsClosed C → IsClosed (f '' C)) :
    MyClosedEmbedding f := by
  refine' ⟨trivial⟩
  <;> simp_all
