import Mathlib

lemma lp.norm_le_of_le_pointwise_real_infty
    {ι : Type*} [Nonempty ι]
    {f g : ℓ^∞(ι)} (h : ∀ i, |f i| ≤ |g i|) :
    ‖f‖ ≤ ‖g‖ := by
  sorry
