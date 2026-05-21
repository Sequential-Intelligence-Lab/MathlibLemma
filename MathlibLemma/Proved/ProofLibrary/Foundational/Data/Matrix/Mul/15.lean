import Mathlib

lemma dotProduct_eq_of_sub_eq_zero [Fintype m] [NonUnitalNonAssocRing α]
    (v w : m → α) (h : v - w = 0) :
    v ⬝ᵥ v = v ⬝ᵥ w := by
  -- First show v = w from v - w = 0
  have hvw : v = w := by
    have := congrArg (fun x => x + w) h
    -- (v - w) + w = 0 + w  simplifies to v = w
    simpa [sub_eq_add_neg, add_comm, add_left_comm, add_assoc] using this
  -- Rewrite the dot product using v = w
  simpa [hvw]
