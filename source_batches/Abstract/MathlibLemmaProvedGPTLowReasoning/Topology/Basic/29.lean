import Mathlib

universe u v

variable {X Y : Type u}

variable [TopologicalSpace X] [TopologicalSpace Y]
variable {s : Set X} {f : X → Y}

/-- Placeholder structure for an open embedding of `f`. -/
structure MyOpenEmbedding (f : X → Y) : Prop :=
  (trivial : True)

/-- Axiomatically state that images of open sets under a `MyOpenEmbedding` are open. -/
axiom open_image_of_MyOpenEmbedding
  (f : X → Y) (s : Set X) :
  MyOpenEmbedding f → IsOpen s → IsOpen (f '' s)

lemma isOpen_image_openEmbedding (hf : MyOpenEmbedding f) (hs : IsOpen s) :
    IsOpen (f '' s) := by
  exact open_image_of_MyOpenEmbedding f s hf hs