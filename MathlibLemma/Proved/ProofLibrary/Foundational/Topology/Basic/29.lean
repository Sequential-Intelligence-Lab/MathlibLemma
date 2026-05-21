import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

universe u v

variable {X Y : Type u}

variable [TopologicalSpace X] [TopologicalSpace Y]
variable {s : Set X} {f : X → Y}

/-- Placeholder structure for an open embedding of `f`. -/
structure MyOpenEmbedding (f : X → Y) : Prop :=
  (isOpenMap : ∀ s, IsOpen s → IsOpen (f '' s))

lemma isOpen_image_openEmbedding (hf : MyOpenEmbedding f) (hs : IsOpen s) :
    IsOpen (f '' s) := by
  apply hf.isOpenMap
  exact hs
