import Mathlib

lemma Real.IsPowMul.comp {R S : Type*} [Monoid R] [Monoid S]
    {f : R → ℝ} {g : S → R} (hf : IsPowMul f) (hg : IsPowMul g) :
    IsPowMul (fun x : S => f (g x)) := by
  sorry
