import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma spectrum.subset_image_of_resolventSet_injective
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) :
    spectrum R a ⊆ (fun r => r) '' spectrum R a := by
  have h_main : ∀ (x : R), x ∈ spectrum R a → x ∈ (fun r => r) '' spectrum R a := by
    intro x hx
    -- We need to show that x is in the image of the identity function applied to the spectrum of a.
    -- This means we need to find some y in the spectrum of a such that (fun r => r) y = x.
    -- Since (fun r => r) is the identity function, we can simply take y = x.
    refine' ⟨x, hx, _⟩
    -- Now we need to show that (fun r => r) x = x, which is trivially true.
    <;> simp
  
  have h_final : spectrum R a ⊆ (fun r => r) '' spectrum R a := by
    -- Use the fact that for every x in the spectrum, x is in the image of the identity function.
    intro x hx
    -- Apply the main lemma to x and hx to get the desired result.
    have h₁ : x ∈ (fun r => r) '' spectrum R a := h_main x hx
    exact h₁
  
  exact h_final
