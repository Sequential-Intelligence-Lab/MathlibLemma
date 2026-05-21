import Mathlib

theorem Complex.exp_sum {ι : Type*} (s : Finset ι) (f : ι → ℂ) :
    Complex.exp (∑ i in s, f i) =
      ∏ i in s, Complex.exp (f i) := by
  sorry
