import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma isOpen_preimage_closedEmbedding_codRestrict
    {f : X → Y} (hf : ClosedEmbedding f) (s : Set X) (hs : IsOpen s) :
    IsOpen (Subtype.val ⁻¹' (f '' s) : Set (range f)) := by
  sorry
