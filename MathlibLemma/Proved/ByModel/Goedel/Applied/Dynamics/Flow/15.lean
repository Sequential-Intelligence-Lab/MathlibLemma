import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma IsInvariant_comap_subtype_val {τ α} (ϕ : τ → α → α) (s : Set α)
    (hs : IsInvariant ϕ s) :
    IsInvariant (fun t (x : s) => (⟨ϕ t x.1, hs t x.2⟩ : s)) (Set.univ : Set s) := by
  have h_main : IsInvariant (fun t (x : s) => (⟨ϕ t x.1, hs t x.2⟩ : s)) (Set.univ : Set s) := by
    intro t x
    -- Simplify the goal using the fact that every element is in the universal set.
    simp [Set.mem_univ]
    <;>
    trivial
  -- Use the previously established fact to complete the proof.
  exact h_main