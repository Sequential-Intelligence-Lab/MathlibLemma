import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma LSeries_eq_mellin {f : ℝ → ℝ} (s : ℂ)
    (hpos : ∀ x > 0, 0 ≤ f x)
    (hdec : ∀ x y, 0 < x → x ≤ y → f y ≤ f x)
    (h_int : IntegrableOn (fun x ↦ (x : ℂ) ^ (-s) * f x) (Set.Ioi 0) volume)
    (hsum : ∀ n : ℕ, f (n+1) = ∫ x in (n : ℝ)..(n+1), f x) :
    LSeries (fun n ↦ f (n+1) : ℕ → ℂ) s =
      ∫ x in (1 : ℝ)..∞, (x : ℂ) ^ (-s) * f x := by
  sorry
