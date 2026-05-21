import Mathlib

lemma Finset.sum_Ioc_inv_pow_le {α : Type*} [LinearOrderedField α]
    (p : ℕ) (hp : 2 ≤ p) {k n : ℕ} (hk : k ≠ 0) (hkn : k ≤ n) :
    (∑ i ∈ Finset.Ioc k n, ((i : α) ^ p)⁻¹)
      ≤ (k : α)^(1 - p) - (n : α)^(1 - p) := by
  sorry
