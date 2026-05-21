import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

theorem lemma_lemma_1 : ∀ (a : ℕ), a ≠ 0 → a ≠ 2 → a > 1 → a ≠ 1 := by 
  intro a ha hne2 hgt
  intro h
  have h1 : a > 1 := hgt
  rw [h] at h1
  all_goals omega