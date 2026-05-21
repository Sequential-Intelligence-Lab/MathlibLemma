import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem HasFDerivAt.comp_const_right'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {E F G : Type*}
    [NormedAddCommGroup E] [NormedSpace 𝕜 E]
    [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 G]
    {c : E} {f : G → F} {x : G}
    {f' : G →L[𝕜] F} :
    HasFDerivAt f f' x →
    HasFDerivAt (fun y : G => (fun _ : E => c) (c)) (0 : G →L[𝕜] E) x := by
  have h₁ : (fun _ : E => c) (c) = c := by
    simp
    <;>
    aesop
  
  have h₂ : (fun y : G => (fun _ : E => c) (c)) = (fun _ : G => c) := by
    funext y
    simp [h₁]
    <;>
    aesop
  
  have h₃ : HasFDerivAt (fun y : G => (fun _ : E => c) (c)) (0 : G →L[𝕜] E) x := by
    have h₄ : HasFDerivAt (fun _ : G => c) (0 : G →L[𝕜] E) x := by
      apply hasFDerivAt_const
    have h₅ : (fun y : G => (fun _ : E => c) (c)) = (fun _ : G => c) := h₂
    rw [h₅]
    exact h₄
  
  intro h
  exact h₃