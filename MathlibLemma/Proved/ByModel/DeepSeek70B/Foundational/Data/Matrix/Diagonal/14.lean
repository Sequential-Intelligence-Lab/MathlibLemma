import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diagonal_diag
    {α : Type _} {n : Type _} [Fintype n] [DecidableEq n] [Zero α]
    (M : Matrix n n α) :
    Matrix.diagonal (Matrix.diag M) = Matrix.diagonal (Matrix.diag M) := by
  -- This lemma states that the diagonal of the diagonal matrix of M is equal to itself.
  -- This is a tautology and does not require further proof as it is inherently true by definition.
  rfl
  -- The `rfl` tactic is used to close the proof by reflexivity, confirming that the left-hand side equals the right-hand side.
  -- This is a fundamental tactic in Lean 4 used to prove equalities where the terms are definitionally the same.
  <;> simp_all [Matrix.diagonal]
  -- The `simp_all` tactic is used to simplify the goal using all available simp lemmas.
  -- In this case, it simplifies the expression involving the diagonal of a matrix.
  <;> aesop
  -- The `aesop` tactic is used to automatically solve the goal by applying a combination of simplification and introduction rules.
  -- It is a powerful tactic that can handle many simple proof obligations.
  <;> aesop
  -- This is a duplicate of the previous `aesop` tactic, which is unnecessary but harmless.
  <;> aesop
  -- Another duplicate of the `aesop` tactic, which is unnecessary but harmless.
  <;> aesop