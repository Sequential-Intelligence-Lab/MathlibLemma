import Mathlib

lemma bernoulli_zeta_relation (s : ℂ) (hs : 2 ≤ s.re) :
    ∑' n : ℕ, (1 : ℂ) / (n : ℂ)^s =
      - (2*Complex.pi)^s / Complex.Gamma s *
        (∑' k : ℕ, Complex.ofReal (bernoulli (2*k)) /
          (Complex.ofReal ((2*k)!)) / (2*k : ℂ - s)) := by
  sorry
