import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma iter_deriv_lhopital_zero_nhds
    {f g : ℝ → ℝ} {a : ℝ} {k : ℕ}
    (hderf : ∀ j ≤ k, ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ ((Nat.iterate deriv j) f) x)
    (hderg : ∀ j ≤ k, ∀ᶠ x in 𝓝 a, DifferentiableAt ℝ ((Nat.iterate deriv j) g) x)
    (hg0 : ∀ᶠ x in 𝓝 a, (Nat.iterate deriv k g) x ≠ 0)
    (hfa : ∀ j < k, Tendsto ((Nat.iterate deriv j) f) (𝓝 a) (𝓝 0))
    (hga : ∀ j < k, Tendsto ((Nat.iterate deriv j) g) (𝓝 a) (𝓝 0)) :
    Tendsto (fun x => f x / g x)
      (𝓝[≠] a)
      (𝓝 ((Nat.iterate deriv k f) a / (Nat.iterate deriv k g) a)) := by
  sorry
