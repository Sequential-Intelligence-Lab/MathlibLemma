import Mathlib


variable {α β γ δ : Type _}

open Stream'
open Stream'.Seq

/-
Lemmas about length, length', Terminates, TerminatedAt
-/
lemma Seq.get?_eq_get?_of_prefix
    {s t : Seq α}
    (h : ∀ n x, s.get? n = some x → t.get? n = some x)
    {n} (ht : t.TerminatedAt n) :
    s.get? n = none := by
  -- Unfold `TerminatedAt` to get an equation for `t.get? n`
  have ht' : t.get? n = none := by
    simpa [Seq.TerminatedAt] using ht
  -- Case split on `s.get? n`
  cases hsn : s.get? n with
  | none =>
      -- Here `s.get? n = none`, so the goal is trivial
      simp [hsn]
  | some x =>
      -- This case will lead to a contradiction with `ht'`.
      exfalso
      have hx : t.get? n = some x := h n x hsn
      -- Rewrite using `ht' : t.get? n = none` to get an impossible equality.
      have : none = some x := by simpa [ht'] using hx
      cases this

/-
Take / Drop and length, get?
-/