import Mathlib

def upperCrossingTime {Ω} (a b : ℝ) (f : ℕ → Ω → ℝ) (N : ℕ) (n : ℕ) (ω : Ω) : ℕ :=
  0

lemma upperCrossingTime_eq_N_iff
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N n : ℕ} {ω : Ω} :
    upperCrossingTime a b f N n ω = N ↔
      ∀ k, n ≤ k → upperCrossingTime a b f N k ω = N := by
  sorry