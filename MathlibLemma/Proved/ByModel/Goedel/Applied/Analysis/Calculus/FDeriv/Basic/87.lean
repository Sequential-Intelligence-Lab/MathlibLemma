import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem HasFDerivAtFilter.comp_const_right_filter'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : E} {f : G → F} {x : G} {L : Filter G}
    {f' : G →L[𝕜] F} :
    HasFDerivAtFilter f f' x L →
    HasFDerivAtFilter (fun y : G => (fun _ : E => c) (c)) (0 : G →L[𝕜] E) x L := by
  intro hf
  have h_main : HasFDerivAtFilter (fun y : G => (fun _ : E => c) (c)) (0 : G →L[𝕜] E) x L := by
    -- Use the lemma that the Fréchet derivative of a constant function is zero.
    have h₁ : (fun y : G => (fun _ : E => c) (c)) = fun _ : G => c := by
      funext y
      simp
    rw [h₁]
    -- Apply the lemma for constant functions
    have h₂ : HasFDerivAtFilter (fun _ : G => c : G → E) (0 : G →L[𝕜] E) x L := by
      -- Use the general result for constant functions
      apply hasFDerivAtFilter_const
    exact h₂
  exact h_main