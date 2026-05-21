import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma diag_diagonal_map
    {m : Type _} [DecidableEq m] [Fintype m]
    {α β : Type _} [Zero α] [Zero β]
    (f : α → β) (hf : f 0 = 0) (d : m → α) :
    Matrix.diag ((Matrix.diagonal d).map f) = fun i : m => f (d i) := by
  have h_main : ∀ (i : m), Matrix.diag ((Matrix.diagonal d).map f) i = f (d i) := by
    intro i
    simp [Matrix.diag_apply, Matrix.map_apply, Matrix.diagonal_apply]
    <;>
    (try simp_all) <;>
    (try aesop) <;>
    (try norm_num) <;>
    (try simp_all [hf]) <;>
    (try aesop)
    <;>
    simp_all [hf]
    <;>
    aesop
  
  have h_final : Matrix.diag ((Matrix.diagonal d).map f) = fun i : m => f (d i) := by
    funext i
    rw [h_main i]
    <;>
    (try simp_all) <;>
    (try aesop) <;>
    (try norm_num) <;>
    (try simp_all [hf]) <;>
    (try aesop)
  
  exact h_final