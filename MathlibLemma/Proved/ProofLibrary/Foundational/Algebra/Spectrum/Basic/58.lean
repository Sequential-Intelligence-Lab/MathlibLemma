import Mathlib

lemma spectrum.sub_mem_sub_iff
    {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (a : A) (r s : R) :
    r - s ∈ spectrum R (a - algebraMap R A s) ↔ r ∈ spectrum R a := by
  -- Rewrite membership in the spectrum as an `IsUnit` condition
  -- and simplify the algebraic expression.
  -- LHS after `spectrum.mem_iff`:
  --   IsUnit ((a - algebraMap R A s) - algebraMap R A (r - s))
  -- Using `map_sub` and ring operations, this simplifies to:
  --   IsUnit (a - algebraMap R A r)
  -- which is exactly the RHS condition.
  simpa [spectrum.mem_iff, map_sub, sub_eq_add_neg, add_comm, add_left_comm, add_assoc]
