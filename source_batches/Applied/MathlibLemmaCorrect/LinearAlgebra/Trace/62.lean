import Mathlib

lemma LinearMap.trace_pow_commute
    {R : Type*} [CommRing R]
    {M : Type*} [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]
    (f g : M →ₗ[R] M) (hfg : f * g = g * f) (n : ℕ) :
    LinearMap.trace R M ((f + g) ^ n) =
      ∑ k in Finset.range (n + 1),
        (Nat.choose n k : R) *
          LinearMap.trace R M (f ^ k * g ^ (n - k)) := by
  sorry
