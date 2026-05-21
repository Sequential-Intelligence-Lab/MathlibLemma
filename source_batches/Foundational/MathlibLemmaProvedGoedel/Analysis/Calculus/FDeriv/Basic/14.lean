import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem HasFDerivWithinAt.comp_tendsto_image_subset
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E E' F : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set E} {t : Set E'} {g : E → E'} {f : E' → F}
    {g' : E →L[𝕜] E'} {f' : E' →L[𝕜] F} {x : E}
    (hg : HasFDerivWithinAt g g' s x)
    (hf : HasFDerivWithinAt f f' (Set.image g s) (g x))
    (hst : Set.MapsTo g s t) (ht : t ⊆ Set.image g s) :
    HasFDerivWithinAt (fun y => f (g y)) (f'.comp g') s x := by
  have h_map : Set.MapsTo g s (Set.image g s) := by
    intro y hy
    exact ⟨y, hy, rfl⟩
  
  have h_main : HasFDerivWithinAt (fun y => f (g y)) (f'.comp g') s x := by
    have h₁ : HasFDerivWithinAt (fun y : E => f (g y)) (f'.comp g') s x := by
      -- Apply the chain rule for HasFDerivWithinAt
      have h₂ : HasFDerivWithinAt (fun y : E => f (g y)) (f'.comp g') s x :=
        HasFDerivWithinAt.comp x hf hg h_map
      exact h₂
    exact h₁
  
  exact h_main