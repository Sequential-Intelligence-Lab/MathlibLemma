import Mathlib

lemma derivWithin_comp_affine {f : ℝ → ℝ} {s : Set ℝ} {a b x : ℝ}
    (hfd : HasDerivWithinAt f (derivWithin f s (a * x + b)) s (a * x + b)) :
    HasDerivWithinAt (fun t => f (a * t + b)) (a * derivWithin f (Set.preimage (fun t => a * t + b) s) x)
      (Set.preimage (fun t => a * t + b) s) x := by
  sorry
