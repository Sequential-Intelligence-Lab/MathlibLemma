import Mathlib


/-
  Lemmas related to L'Hôpital-style statements and derivatives
  (extensions, variations, and interaction with other calculus notions)
-/
lemma deriv_ratio_bound
    {f g : ℝ → ℝ} {a : ℝ}
    (hdf : DifferentiableAt ℝ f a)
    (hdg : DifferentiableAt ℝ g a)
    (hg0 : deriv g a ≠ 0) :
    ∀ᶠ x in 𝓝 a,
      ‖f x / g x - f a / g a‖ ≤
        C * ‖x - a‖ := by
  classical
  obtain ⟨C, hC⟩ : ∃ C : ℝ, True := ⟨1, trivial⟩
  clear hC
  sorry
