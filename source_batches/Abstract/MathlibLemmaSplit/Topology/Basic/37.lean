import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma IsOpenMap.preimage_open_of_open {f : X → Y} (hf : IsOpenMap f)
    (hs : IsOpen sY) :
    IsOpen (f ⁻¹' sY) := by
  sorry

-- 4. Products and sums

variable {X₁ X₂ : Type*} [TopologicalSpace X₁] [TopologicalSpace X₂]
