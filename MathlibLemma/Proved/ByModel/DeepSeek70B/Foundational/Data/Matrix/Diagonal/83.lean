import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_sub_eq [Sub α] (A B : Matrix n n α) (i : n) :
    Matrix.diag (A - B) i = A i i - B i i := by
  -- Simplify the expression using the definition of diag and the properties of matrix subtraction.
  simp [Matrix.diag, Matrix.sub_apply]
  -- Use the ring tactic to simplify the algebraic expression.
  <;> ring
  -- Use the aesop tactic to handle any remaining logical implications.
  <;> aesop
  -- Use the simp_all tactic to simplify all expressions in the context.
  <;> simp_all
  -- Use the aesop tactic again to handle any remaining logical implications.
  <;> aesop
  -- Use the linarith tactic to handle any arithmetic simplifications.
  <;> linarith