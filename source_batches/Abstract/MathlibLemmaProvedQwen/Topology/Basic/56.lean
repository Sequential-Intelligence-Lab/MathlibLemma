import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

universe u v w x

variable {α β γ X Y Z ι κ : Type*}

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}

open Filter

lemma lim_map_of_comp_equiv {f : X → Y} {e : X ≃ X}
    (he : Continuous e) (he' : Continuous e.symm)
    {l : Filter X} :
    Tendsto (f ∘ e) l (Filter.map f (Filter.map e l)) := by
  rw [Filter.map_map]
  exact le_rfl