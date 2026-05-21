import Mathlib

lemma deriv_pow'
    {𝕜 : Type*} [NontriviallyNormedField 𝕜]
    (f : 𝕜 → 𝕜) (n : ℕ) :
    deriv (fun x => (f x)^n) =
      fun x => n * (f x)^(n-1) * deriv f x := by
  sorry
