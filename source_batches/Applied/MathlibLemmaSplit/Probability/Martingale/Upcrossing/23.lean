import Mathlib

lemma lowerCrossingTime_eq_N_iff
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N n : ℕ} {ω : Ω} :
    lowerCrossingTime a b f N n ω = N ↔
      ∀ k, n ≤ k → lowerCrossingTime a b f N k ω = N := by
  sorry
