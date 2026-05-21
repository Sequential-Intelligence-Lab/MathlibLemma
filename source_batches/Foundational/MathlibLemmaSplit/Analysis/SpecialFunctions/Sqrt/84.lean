import Mathlib

lemma sqrt_even_comp {f : ℝ → ℝ} (hf : Function.Even f) :
    Function.Even (fun x => √(f x)) := by
  sorry
