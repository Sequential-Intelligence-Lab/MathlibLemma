import Mathlib

lemma crossingTime_symmetry
    {Ω} {f : ℕ → Ω → ℝ} {a b : ℝ} {N n : ℕ} {ω : Ω}
    (h : ∀ k ω, f k ω = -f k ω) :
    upperCrossingTime a b f N n ω = lowerCrossingTime (-b) (-a) (fun n ω => -f n ω) N n ω := by
  sorry
