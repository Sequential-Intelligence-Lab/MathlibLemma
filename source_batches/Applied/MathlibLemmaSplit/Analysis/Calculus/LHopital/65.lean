import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma iter_deriv_lhopital_zero_atTop
    {f g : ℝ → ℝ} {k : ℕ}
    (hderf : ∀ j ≤ k, ∀ᶠ x in atTop, DifferentiableAt ℝ ((Nat.iterate deriv j) f) x)
    (hderg : ∀ j ≤ k, ∀ᶠ x in atTop, DifferentiableAt ℝ ((Nat.iterate deriv j) g) x)
    (hg0 : ∀ᶠ x in atTop, (Nat.iterate deriv k g) x ≠ 0)
    (hfa : ∀ j < k, Tendsto ((Nat.iterate deriv j) f) atTop (𝓝 0))
    (hga : ∀ j < k, Tendsto ((Nat.iterate deriv j) g) atTop (𝓝 0)) :
    Tendsto (fun x => f x / g x)
      atTop
      (𝓝 ((Nat.iterate deriv k f) 0 / (Nat.iterate deriv k g) 0)) := by
  sorry
