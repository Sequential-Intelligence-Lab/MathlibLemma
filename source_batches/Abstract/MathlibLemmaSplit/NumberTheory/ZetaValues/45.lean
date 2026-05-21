import Mathlib

lemma summable_deriv_bernoulli_fourier (k : ℕ) (hk : 2 ≤ k) :
    Summable (fun n : ℤ => (n : ℂ) * bernoulliFourierCoeff k n) := by
  sorry
