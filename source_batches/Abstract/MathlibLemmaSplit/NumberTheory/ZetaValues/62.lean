import Mathlib

lemma bernoulliFun_comp_circle (k : ℕ) :
    ∀ z : 𝕌, (periodizedBernoulli k z) =
      bernoulliFun k (Classical.choice (AddCircle.exists_sec (by decide) z)) := by
  sorry
