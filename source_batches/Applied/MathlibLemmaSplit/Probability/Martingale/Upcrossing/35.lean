import Mathlib

lemma upcrossingStrat_eq_one_iff
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N n : ℕ} {ω : Ω} :
    upcrossingStrat a b f N n ω = 1 ↔
      ∃ k ∈ Finset.range N,
        lowerCrossingTime a b f N k ω ≤ n ∧
        n < upperCrossingTime a b f N (k+1) ω := by
  sorry
