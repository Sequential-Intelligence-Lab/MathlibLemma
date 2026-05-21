import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma tendsto_of_closed_nhds {f : α → X} {x : X}
    (hs : ∀ s ∈ 𝓝 x, IsClosed s)
    (hl : Tendsto f lα (𝓝 x)) :
    ∀ᶠ a in lα, f a ∈ ⋂₀ {s | s ∈ 𝓝 x} := by
  sorry
