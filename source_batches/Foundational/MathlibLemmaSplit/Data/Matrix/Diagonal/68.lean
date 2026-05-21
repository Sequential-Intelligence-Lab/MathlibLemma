import Mathlib

lemma diag_ofNat [AddMonoidWithOne α] (k : ℕ) [k.AtLeastTwo] :
    diag (OfNat.ofNat k : Matrix n n α) = fun _ : n => (OfNat.ofNat k : α) := by
  sorry
