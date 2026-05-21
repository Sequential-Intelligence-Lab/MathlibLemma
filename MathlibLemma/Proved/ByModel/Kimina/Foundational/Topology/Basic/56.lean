import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


universe u v w x

variable {α β γ X Y Z ι κ : Type*}

variable [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
variable {s t u : Set X} {A B : Set (Set X)} {f : X → Y} {g : Y → Z}

open Filter

theorem lim_map_of_comp_equiv {f : X → Y} {e : X ≃ X}
    (he : Continuous e) (he' : Continuous e.symm)
    {l : Filter X} :
    Tendsto (f ∘ e) l (Filter.map f (Filter.map e l)) := by
  apply tendsto_iff_forall_eventually_mem.mpr
  intro s hs
  have h1 : (f ∘ e) ⁻¹' s ∈ l := by
    have h2 : f ⁻¹' s ∈ Filter.map e l := by
      have h3 : s ∈ Filter.map f (Filter.map e l) := hs
      simpa using h3
    have h3 : e ⁻¹' (f ⁻¹' s) ∈ l := by
      have h4 : f ⁻¹' s ∈ Filter.map e l := h2
      simpa using h4
    have h4 : (f ∘ e) ⁻¹' s = e ⁻¹' (f ⁻¹' s) := by
      ext x
      simp [Function.comp_apply]
    rw [h4]
    exact h3
  exact h1