import Mathlib

lemma upcrossingStrat_eq_indicator_interval
    {Ω} {a b : ℝ} {f : ℕ → Ω → ℝ} {N : ℕ}
    {ω : Ω} :
    (upcrossingStrat a b f N · ω) =
      (fun n => (∑ k ∈ Finset.range N,
        (Set.Ico (lowerCrossingTime a b f N k ω)
                 (upperCrossingTime a b f N (k+1) ω)).indicator (1 : ℕ → ℝ) n)) := by
  sorry
