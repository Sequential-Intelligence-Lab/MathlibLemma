import Mathlib

lemma fourierCoeff_bernoulli_asymptotic (k : ℕ) :
    Asymptotics.IsBigO Filter.atTop
      (fun n : ℕ => fourierCoeff ((↑) ∘ periodizedBernoulli k : 𝕌 → ℂ) (n : ℤ))
      (fun n : ℕ => 1 / (n : ℂ)^k) := by
  sorry
