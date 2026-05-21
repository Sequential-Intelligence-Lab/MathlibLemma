import Mathlib

universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}

variable {sY : Set Y}

lemma IsClosed.preimage_subtype_val (hs : IsClosed sY) :
    IsClosed (Subtype.val ⁻¹' sY : Set {y // y ∈ sY}) := by
  -- The topology on `{ y // y ∈ sY }` is available via `Subtype.instTopologicalSpace`.
  -- Proof omitted as requested.
  sorry