import Mathlib

lemma pow_eq_one_mod {M : Type*} [Monoid M] {x : M} {m n : ℕ}
    (hm : x ^ m = 1) (hdiv : m ∣ n) :
    x ^ n = 1 := by
  rcases hdiv with ⟨k, hk⟩
  subst hk
  -- Now the goal is `x ^ (m * k) = 1`
  -- Use `pow_mul` to rewrite, then use `hm`, and simplify.
  simpa [pow_mul, hm]
