import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma limUnder_comp_tendsto {f : α → β} {g : β → X}
    (hf : Tendsto f lα lβ)
    (hg : ∃ x, Tendsto g lβ (𝓝 x)) :
    limUnder lα (g ∘ f) = limUnder lβ g := by
  sorry
