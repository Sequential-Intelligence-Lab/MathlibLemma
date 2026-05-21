import Mathlib

lemma Fin.succ_ne_self {n : ℕ} {i : Fin n} : i.succ ≠ i.castSucc := by
  intro h
  -- Take underlying natural numbers of both sides of the equality
  have := congrArg (fun j : Fin (n + 1) => (j : ℕ)) h
  -- Now this states that i.val.succ = i.val
  have h' : i.val.succ = i.val := by
    simpa using this
  -- This contradicts the standard fact that succ n ≠ n
  exact Nat.succ_ne_self _ h'
