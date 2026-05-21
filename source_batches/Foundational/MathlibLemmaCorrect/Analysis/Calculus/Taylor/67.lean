import Mathlib

theorem taylorCoeffWithin_real_mul
    (f g : ℝ → ℝ) (k : ℕ) (s : Set ℝ) (x₀ : ℝ) :
    taylorCoeffWithin (fun x => f x * g x) k s x₀ =
      ∑ i in Finset.range (k + 1),
        ((Nat.choose k i : ℝ) *
          taylorCoeffWithin f i s x₀ *
          taylorCoeffWithin g (k - i) s x₀) := by
  sorry
