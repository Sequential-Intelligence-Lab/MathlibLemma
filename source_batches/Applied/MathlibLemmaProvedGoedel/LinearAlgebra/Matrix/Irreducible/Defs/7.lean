import Mathlib
import Aesop
set_option maxHeartbeats 0
open BigOperators Real Nat Topology Rat

lemma Quiver.Path.length_comp'
    {V : Type*} [Quiver V] {a b c : V}
    (p₁ : Quiver.Path a b) (p₂ : Quiver.Path b c) :
    (p₁.comp p₂).length = p₁.length + p₂.length := by
  have h_main : (p₁.comp p₂).length = p₁.length + p₂.length := by
    induction p₁ with
    | nil =>
      -- Base case: p₁ is the empty path
      simp [Quiver.Path.comp]
    | cons f p ih =>
      -- Inductive step: p₁ is a cons of f and p
      simp_all [Quiver.Path.comp, Quiver.Path.length, Nat.add_assoc]
      <;>
      (try omega) <;>
      (try ring_nf at *) <;>
      (try linarith)
      <;>
      simp_all [Quiver.Path.length]
      <;>
      omega
  
  exact h_main