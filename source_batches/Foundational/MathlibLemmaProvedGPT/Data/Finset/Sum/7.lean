import Mathlib

lemma disjSum_inter_right {α β} [DecidableEq α] [DecidableEq β]
    (s : Finset α) (t₁ t₂ : Finset β) :
    s.disjSum (t₁ ∩ t₂) = (s.disjSum t₁) ∩ (s.disjSum t₂) := by
  -- extensionality on elements of `α ⊕ β`
  apply Finset.ext
  intro x
  -- split on whether `x` is on the left or right of the sum
  cases x with
  | inl a =>
      -- x = Sum.inl a
      -- simplify membership on both sides
      simp [Finset.mem_inter, Finset.mem_disjSum]
  | inr b =>
      -- x = Sum.inr b
      -- simplify membership on both sides; intersection on β behaves as expected
      simp [Finset.mem_inter, Finset.mem_disjSum, and_left_comm, and_assoc]