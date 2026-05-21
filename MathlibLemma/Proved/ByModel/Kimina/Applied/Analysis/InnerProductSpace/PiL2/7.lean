import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat


open scoped BigOperators

-- Use `Pi` directly; name mentions EuclideanSpace but we don't depend on it.
lemma EuclideanSpace.single_ne_zero_iff
    {ι 𝕜 : Type*} [DecidableEq ι] [Zero 𝕜]
    {i : ι} {a : 𝕜} :
    (Pi.single i a : ι → 𝕜) ≠ 0 ↔ a ≠ 0 := by 
  constructor
  · -- Assume (Pi.single i a : ι → 𝕜) ≠ 0, prove a ≠ 0
    intro h
    by_contra ha
    have h1 : (Pi.single i a : ι → 𝕜) = 0 := by
      funext j
      simp [ha, Pi.single]
    contradiction
  · -- Assume a ≠ 0, prove (Pi.single i a : ι → 𝕜) ≠ 0
    intro ha
    intro h
    have h1 : (Pi.single i a : ι → 𝕜) i = 0 := by
      rw [h]
      simp
    have h2 : a = 0 := by
      simpa using h1
    contradiction