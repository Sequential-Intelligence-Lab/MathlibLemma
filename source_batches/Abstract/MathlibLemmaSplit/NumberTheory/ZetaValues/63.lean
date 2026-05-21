import Mathlib

lemma zeta_nat_injective :
    Function.Injective (fun k : ℕ => ∑' n : ℕ, (1 : ℝ) / (n : ℝ)^(2*k)) := by
  sorry
