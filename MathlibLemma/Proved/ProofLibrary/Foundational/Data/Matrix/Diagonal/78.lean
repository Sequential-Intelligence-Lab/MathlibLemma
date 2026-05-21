import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_submatrix'
    {m n : Type _} {α : Type _}
    (A : Matrix m m α) (e : n → m) :
    Matrix.diag (A.submatrix e e) = Matrix.diag A ∘ e := by
  have h_main : ∀ (i : n), (Matrix.diag (A.submatrix e e)) i = (Matrix.diag A ∘ e) i := by
    intro i
    simp [Matrix.diag, Matrix.submatrix]
    <;>
    simp_all [Function.comp_apply]
    <;>
    rfl
  
  have h_final : Matrix.diag (A.submatrix e e) = Matrix.diag A ∘ e := by
    funext i
    apply h_main
  
  apply h_final
