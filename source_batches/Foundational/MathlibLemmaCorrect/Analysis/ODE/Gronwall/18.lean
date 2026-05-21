import Mathlib

lemma gronwallBound_lipschitz_x (δ K ε : ℝ) (hK : 0 ≤ K) (hε : 0 ≤ ε) :
    ∀ R > 0, ∃ L, 0 ≤ L ∧ ∀ x y ∈ Icc (-R) R,
      |gronwallBound δ K ε x - gronwallBound δ K ε y| ≤ L * |x - y| := by
  sorry
