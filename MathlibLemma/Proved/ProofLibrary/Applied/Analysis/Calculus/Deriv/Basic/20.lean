import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma HasDerivAt.mul'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    {x : 𝕜}
    {f g : 𝕜 → 𝕜} {f' g' : 𝕜}
    (hf : HasDerivAt f f' x)
    (hg : HasDerivAt g g' x) :
    HasDerivAt (fun y => f y * g y) (f' * g x + f x * g') x := by
  have h1 : HasDerivAt (fun y => f y * g y) (f x * g' + g x * f') x := by
    -- Use the product rule for derivatives
    have h₂ : HasDerivAt (fun y : 𝕜 => f y * g y) (f x * g' + g x * f') x := by
      -- Apply the product rule for derivatives
      have h₃ : HasDerivAt f f' x := hf
      have h₄ : HasDerivAt g g' x := hg
      -- Use the product rule from the library
      have h₅ : HasDerivAt (fun y : 𝕜 => f y * g y) (f x * g' + g x * f') x := by
        convert HasDerivAt.mul h₃ h₄ using 1 <;> ring
      exact h₅
    exact h₂
  
  have h2 : f x * g' + g x * f' = f' * g x + f x * g' := by
    have h₃ : g x * f' = f' * g x := by
      rw [mul_comm]
    rw [h₃]
    <;>
    simp_all [add_comm, add_left_comm, add_assoc]
    <;>
    ring_nf
    <;>
    simp_all [add_comm, add_left_comm, add_assoc]
    <;>
    linarith
  
  have h3 : HasDerivAt (fun y => f y * g y) (f' * g x + f x * g') x := by
    have h₄ : HasDerivAt (fun y => f y * g y) (f x * g' + g x * f') x := h1
    have h₅ : f x * g' + g x * f' = f' * g x + f x * g' := h2
    have h₆ : HasDerivAt (fun y => f y * g y) (f' * g x + f x * g') x := by
      convert h₄ using 1
      <;> simp [h₅]
      <;> ring_nf
      <;> simp_all
      <;> linarith
    exact h₆
  
  exact h3
