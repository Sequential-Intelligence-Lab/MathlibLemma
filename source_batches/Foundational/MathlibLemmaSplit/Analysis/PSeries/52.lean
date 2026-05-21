import Mathlib

lemma Real.summable_pow_div_nat_succ {α : Type*} [NormedField α]
    (x : α) (q : ℕ) (hq : 1 < q) :
    Summable fun n : ℕ => ‖x / (n + 1 : α) ^ q‖ := by
  sorry
