import Mathlib

lemma Real.log_tendsto_atBot_iff {f : ℝ → ℝ} :
    Tendsto f (Filter.nhdsWithin 0 {0}ᶜ) Filter.atBot →
    Tendsto (fun x => Real.log (f x)) (Filter.nhdsWithin 0 {0}ᶜ) Filter.atBot := by
  sorry
