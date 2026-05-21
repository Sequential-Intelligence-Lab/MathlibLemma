import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma HasDerivWithinAt.add_const'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F]
    {s : Set 𝕜} {f : 𝕜 → F} {f' : F} {x : 𝕜} (c : F)
    (hf : HasDerivWithinAt f f' s x) :
    HasDerivWithinAt (fun y => f y + c) f' s x := by
  have h_const : HasDerivWithinAt (fun y : 𝕜 => c) (0 : F) s x := by
    have h : HasDerivWithinAt (fun y : 𝕜 => c) (0 : F) s x := by
      -- Use the fact that the derivative of a constant function is zero
      apply hasDerivWithinAt_const
    exact h
  
  have h_sum : HasDerivWithinAt (fun y : 𝕜 => f y + c) (f' + (0 : F)) s x := by
    have h1 : HasDerivWithinAt (fun y : 𝕜 => f y + c) (f' + (0 : F)) s x := by
      -- Apply the sum rule for derivatives
      have h2 : HasDerivWithinAt (fun y : 𝕜 => f y + c) (f' + (0 : F)) s x :=
        hf.add h_const
      exact h2
    exact h1
  
  have h_final : HasDerivWithinAt (fun y => f y + c) f' s x := by
    have h₁ : HasDerivWithinAt (fun y : 𝕜 => f y + c) (f' + (0 : F)) s x := h_sum
    have h₂ : f' + (0 : F) = f' := by
      -- Simplify the expression f' + 0 to f'
      simp [add_zero]
    -- Use the fact that f' + 0 = f' to conclude the proof
    convert h₁ using 1
    <;> simp_all [h₂]
    <;> try norm_num
    <;> try ring
    <;> try simp_all
  
  exact h_final
