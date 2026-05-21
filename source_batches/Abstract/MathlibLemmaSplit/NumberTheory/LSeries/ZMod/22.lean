import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma LSeries_eq_tsum_mul_zeta {a : ℕ → ℂ} {s : ℂ}
    (hs : 1 < s.re)
    (ha : Summable a)
    (hp : ∀ n, 0 < n → ∑' d : ℕ, a d * (if d ∣ n then 1 else 0) = a n) :
    LSeries (fun n ↦ a n) s =
      (∑' n : ℕ, a n / (n : ℂ) ^ s) * riemannZeta s := by
  sorry
