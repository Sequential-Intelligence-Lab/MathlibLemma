import Mathlib

lemma bernoulliFun_bounded_atTop (k : ℕ) :
    (Filter.Tendsto (fun x : ℝ => bernoulliFun k x) Filter.atTop Filter.atTop) ∨
      (Filter.Tendsto (fun x : ℝ => bernoulliFun k x) Filter.atTop Filter.atBot) := by
  sorry
