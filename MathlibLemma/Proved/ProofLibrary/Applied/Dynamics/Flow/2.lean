import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

/-
Invariant and forward invariant sets
-/
lemma IsInvariant.sInter {τ α} (ϕ : τ → α → α) (𝒮 : Set (Set α))
    (h𝒮 : ∀ s ∈ 𝒮, IsInvariant ϕ s) :
    IsInvariant ϕ (⋂₀ 𝒮) := by
  intro t x hx
  intro s hs
  apply (h𝒮 s hs t)
  exact hx s hs
