import Mathlib

lemma Filter.atTop_mono_iff_nat {f : ℕ → ℕ} :
    Filter.comap f Filter.atTop = Filter.atTop ↔
      ∀ N, ∃ n ≥ N, N ≤ f n := by
  sorry
