import Mathlib

lemma sqrt_odd_comp_sq {f : ℝ → ℝ} (hf : Function.Odd f) :
    Function.Even (fun x => √(f x ^ 2)) := by
  -- Expand the definition of even
  unfold Function.Even
  intro x
  -- Use oddness and simplification of squares of negatives
  simpa [hf x, pow_two]