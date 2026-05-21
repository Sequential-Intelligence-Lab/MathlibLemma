import Mathlib


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

-- 1. Basic structural lemmas about open and closed sets

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}
lemma tendsto_of_closed_nhds_unique [T1Space X]
    {f : α → X} {l : Filter α} {x y : X}
    (hx : Tendsto f l (𝓝 x)) (hy : Tendsto f l (𝓝 y)) :
    x = y := by
  sorry
