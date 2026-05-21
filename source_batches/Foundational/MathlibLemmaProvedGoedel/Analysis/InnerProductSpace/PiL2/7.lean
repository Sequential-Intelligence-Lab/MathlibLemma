import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma EuclideanSpace.single_ne_zero_iff
    {ι 𝕜 : Type*} [DecidableEq ι] [Zero 𝕜]
    {i : ι} {a : 𝕜} :
    (Pi.single i a : ι → 𝕜) ≠ 0 ↔ a ≠ 0 := by
  have h_forward : (Pi.single i a : ι → 𝕜) ≠ 0 → a ≠ 0 := by
    intro h_ne_zero
    by_contra h_a_zero
    -- Assume a = 0 and show that Pi.single i a = 0, contradicting h_ne_zero
    have h_single_zero : (Pi.single i a : ι → 𝕜) = 0 := by
      ext j
      simp [h_a_zero, Pi.single_apply]
      <;> aesop
    -- Contradiction arises as h_ne_zero states that Pi.single i a ≠ 0
    exact h_ne_zero h_single_zero
  
  have h_backward : a ≠ 0 → (Pi.single i a : ι → 𝕜) ≠ 0 := by
    intro h_a_ne_zero
    by_contra h_single_zero
    -- Assume Pi.single i a = 0 and derive a contradiction
    have h_a_zero : a = 0 := by
      have h1 : (Pi.single i a : ι → 𝕜) = 0 := h_single_zero
      have h2 : (Pi.single i a : ι → 𝕜) i = (0 : ι → 𝕜) i := by rw [h1]
      simp [Pi.single_apply] at h2
      <;> simpa using h2
    -- Contradiction arises as h_a_ne_zero states that a ≠ 0
    exact h_a_ne_zero h_a_zero
  
  exact ⟨h_forward, h_backward⟩